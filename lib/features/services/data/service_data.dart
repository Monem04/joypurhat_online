import '../models/service_item.dart';
import 'package:flutter/material.dart';

class ServiceData {
  static const homeServices = <ServiceItem>[
    ServiceItem(titleBn: "জরুরি সেবা", icon: Icons.warning_amber_rounded, descriptionBn: "জরুরি নম্বর, দ্রুত সহায়তা ও হটলাইন।"),
    ServiceItem(titleBn: "ফায়ার সার্ভিস", icon: Icons.fire_truck_outlined, descriptionBn: "ফায়ার সার্ভিস নম্বর ও লোকেশন তথ্য।"),
    ServiceItem(titleBn: "এম্বুলেন্স", icon: Icons.local_car_wash, descriptionBn: "এম্বুলেন্স কল, নিকটস্থ সেবা।"),

    ServiceItem(titleBn: "হাসপাতাল", icon: Icons.local_hospital_outlined, descriptionBn: "হাসপাতাল/ক্লিনিক তথ্য ও লোকেশন।"),
    ServiceItem(titleBn: "ডায়াগনস্টিক", icon: Icons.biotech_outlined, descriptionBn: "ডায়াগনস্টিক সেন্টার, টেস্ট তথ্য।"),
    ServiceItem(titleBn: "ডেন্টাল", icon: Icons.medical_services_outlined, descriptionBn: "ডাক্তার তালিকা, বিশেষজ্ঞ, যোগাযোগ।"),

    ServiceItem(titleBn: "আবাসিক হোটেল", icon: Icons.hotel_outlined, descriptionBn: "Hotel details।"),
    ServiceItem(titleBn: "রেস্টুরেন্ট", icon: Icons.restaurant, descriptionBn: "Restaurant details"),
    ServiceItem(titleBn: "হ্যান্ডমেক ফুড", icon: Icons.no_food, descriptionBn: "Hand make food item"),

  ];

  static const allServices = <ServiceItem>[
    ServiceItem(titleBn: "স্কুল কলেজে", icon: Icons.school_outlined, descriptionBn: "স্কুল/কলেজ তথ্য, নোটিশ।"),
    ServiceItem(titleBn: "মাদ্রাসা", icon: Icons.reduce_capacity, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),
    ServiceItem(titleBn: "কোচিং&প্রাইভেট", icon: Icons.cast_for_education_outlined, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),

    ServiceItem(titleBn: "আন্তনগর বাস  ", icon: Icons.directions_bus_outlined, descriptionBn: "ব্যাংক ও এটিএম লোকেশন।"),
    ServiceItem(titleBn: "আন্তনগর ট্রেন", icon: Icons.train_sharp, descriptionBn: "ভ্রমণ গাইড ও তথ্য।"),
    ServiceItem(titleBn: "বিআরটিসি বাস", icon: Icons.bus_alert, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),

    ServiceItem(titleBn: "দর্শনীয় স্থান", icon: Icons.place_outlined, descriptionBn: "জেলার দর্শনীয় স্থান।"),
    ServiceItem(titleBn: "পর্যটন", icon: Icons.travel_explore_outlined, descriptionBn: "ভ্রমণ গাইড ও তথ্য।"),
    ServiceItem(titleBn: "জেলা ইতিহাস", icon: Icons.menu_book_outlined, descriptionBn: "Joypurhat জেলার ইতিহাস।"),

    ServiceItem(titleBn: "Joypurhat\nঅনলাইন বাজার", icon: Icons.storefront_outlined, descriptionBn: "জেলার গুরুত্বপূর্ণ বাজার/দোকান তথ্য ও সেবা।"),
    ServiceItem(titleBn: "আইটি সার্ভিস\nসমূহ", icon: Icons.computer_outlined, descriptionBn: "আইটি সাপোর্ট, কম্পিউটার/প্রিন্টিং সেবা।"),
    ServiceItem(titleBn: "Shop\nডিরেক্টরি", icon: Icons.shopping_bag_outlined, descriptionBn: "দোকান, ব্যবসা ও প্রতিষ্ঠান ডিরেক্টরি।"),

    ServiceItem(titleBn: "জেলা সাংবাদিক", icon: Icons.mic_none_outlined, descriptionBn: "সাংবাদিক/মিডিয়া কন্টাক্ট।"),
    ServiceItem(titleBn: "সংবাদ পত্র", icon: Icons.newspaper_outlined, descriptionBn: "জেলা সংবাদ ও আপডেট।"),
    ServiceItem(titleBn: "জন প্রতিনিধি", icon: Icons.how_to_vote_outlined, descriptionBn: "জনপ্রতিনিধি তালিকা।"),

    ServiceItem(titleBn: "বিদ্যুৎ অফিস", icon: Icons.electric_bolt_sharp, descriptionBn: "বিদ্যুৎ অফিস কন্টাক্ট।"),
    ServiceItem(titleBn: "ওয়াইফাই", icon: Icons.wifi, descriptionBn: "ওয়াইফাই অফিস কন্টাক্ট।"),
    ServiceItem(titleBn: "সার্ভিস ম্যান", icon: Icons.home_repair_service, descriptionBn: "সার্ভিস ম্যান কন্টাক্ট।"),

    ServiceItem(titleBn: "বাসা ভড়া ", icon: Icons.house_outlined, descriptionBn: "ব্যাংক ও এটিএম লোকেশন।"),
    ServiceItem(titleBn: "মেস ভড়া", icon: Icons.home_work_outlined, descriptionBn: "ভ্রমণ গাইড ও তথ্য।"),
    ServiceItem(titleBn: "হোস্টেল", icon: Icons.home_work_sharp, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),

    ServiceItem(titleBn: "কমিউনিটি সেন্টার", icon: Icons.event_available, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),
    ServiceItem(titleBn: "ডেকোরেশন", icon: Icons.celebration_outlined, descriptionBn: "ইভেন্ট ডেকোরেশন সার্ভিস।"),
    ServiceItem(titleBn: "ফটোগ্রাফি সিনেমাটোগ্রাফি", icon: Icons.camera_alt_outlined, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),

    ServiceItem(titleBn: "বিউটি পার্লার", icon: Icons.call_outlined, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),
    ServiceItem(titleBn: "ফটো&ভিডিও সেন্টার", icon: Icons.video_library_outlined, descriptionBn: "ফটো & ভিডিও গ্যালারি।"),
    ServiceItem(titleBn: "হেল্পলাইন", icon: Icons.call_outlined, descriptionBn: "প্রয়োজনীয় নম্বর তালিকা।"),


    ServiceItem(titleBn: "উপজেলা", icon: Icons.account_balance_outlined, descriptionBn: "উপজেলা অফিস ও সেবা।"),
    ServiceItem(titleBn: "প্রবাসী", icon: Icons.flight_takeoff_outlined, descriptionBn: "প্রবাসী তথ্য ও সহায়তা।"),
    ServiceItem(titleBn: "পাসপোর্ট & ভিসা", icon: Icons.supervisor_account_outlined, descriptionBn: "প্রবাসী তথ্য ও সহায়তা।"),

    ServiceItem(titleBn: "ব্যাংক/এটিএম", icon: Icons.account_balance_wallet_outlined, descriptionBn: "ব্যাংক ও এটিএম লোকেশন।"),
    ServiceItem(titleBn: "বাবুর্চি", icon: Icons.restaurant_menu, descriptionBn: "ব্যাংক ও এটিএম লোকেশন।"),
    ServiceItem(titleBn: "গ্রন্থাগার", icon: Icons.local_library_outlined, descriptionBn: "সরকারি কলেজ এর পাশে লোকেশন।"),

  ];
}