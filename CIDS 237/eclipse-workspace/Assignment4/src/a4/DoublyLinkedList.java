package a4;

public class DoublyLinkedList {

    private Node first = null;
    private Node last = null;

    public static class Node {
        int key;
        Node prev;
        Node next;
    }

    public void addFirst(int key) {
        Node newNode = new Node();
        newNode.key = key;

        if (isEmpty()) {
            last = newNode;
        } else {
            first.prev = newNode;
            newNode.next = first;
        }
        first = newNode;
    }

    public void addLast(int key) {
        Node newNode = new Node();
        newNode.key = key;

        if (isEmpty()) {
            first = newNode;
        } else {
            last.next = newNode;
            newNode.prev = last;
        }
        last = newNode;
    }

    public void deleteFirst() {
        if (isEmpty()) return;

        first = first.next;
        if (first != null) {
            first.prev = null;
        } else {
            last = null;
        }
    }

    public void deleteLast() {
        if (isEmpty()) return;

        last = last.prev;
        if (last != null) {
            last.next = null;
        } else {
            first = null;
        }
    }

    public Node find(int key) {
        Node current = first;
        while (current != null && current.key != key) { // stops it from searching forever
            current = current.next;
        }
        return current;
    }

    public boolean deleteKey(int key) {
        Node current = find(key);
        if (isEmpty()) return false;

        if (current.prev != null) {
            current.prev.next = current.next;
        } else {
            first = current.next;
        }

        if (current.next != null) {
            current.next.prev = current.prev;
        } else {
            last = current.prev;
        }

        return true;
    }

    public boolean isEmpty() {
        return first == null;
    }

    public String toString() {
        StringBuilder ret = new StringBuilder();

        if (isEmpty()) return "null";

        Node currentNode = first;

        while (currentNode != null) {
            ret.append(currentNode.key).append(" -> ");
            currentNode = currentNode.next;
        }
        ret.append("null");
        return ret.toString();
    }
}
