import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第二十三条（节选）　国有化石博物馆以及其他国有化石收藏单位的工作人员丢失、故意损坏馆藏化石或者私自出售、赠送给其他单位和个人，尚不构成犯罪的，责令其赔偿或者追回化石，并由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_936531c486b1_23 : Rule :=
  ⟨"国有化石博物馆以及其他国有化石收藏单位的工作人员丢失、故意损坏馆藏化石或者私自出售、赠送给其他单位和个人，尚不构成犯罪的，责令其赔偿或者追回化石，并", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_936531c486b1_23 (e : Evidence) :
    review check_936531c486b1_23 e = .found ↔ (e check_936531c486b1_23).applicable = .yes ∧
      (documented check_936531c486b1_23 e check_936531c486b1_23.first ∨ documented check_936531c486b1_23 e check_936531c486b1_23.second) :=
  found_iff check_936531c486b1_23 e
example : tests check_936531c486b1_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三十二条（节选）　违反本条例，在大伙房水库输水工程水源保护区从事影响水质安全活动的，由环境保护行政主管部门或者有关部门依照有关法律、法规的规定处罚。
机关承办候选逐项核对
-/
def check_f03923fd2e64_32 : Rule :=
  ⟨"违反本条例，在大伙房水库输水工程水源保护区从事影响水质安全活动的，", "环境保护行政主管部门", "有关部门", "依照有关法律、法规的规定处罚"⟩
theorem rule_f03923fd2e64_32 (e : Evidence) :
    review check_f03923fd2e64_32 e = .found ↔ (e check_f03923fd2e64_32).applicable = .yes ∧
      (documented check_f03923fd2e64_32 e check_f03923fd2e64_32.first ∨ documented check_f03923fd2e64_32 e check_f03923fd2e64_32.second) :=
  found_iff check_f03923fd2e64_32 e
example : tests check_f03923fd2e64_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五十条（节选）　旅行社违反本条例第二十八条第六项规定的，由旅游主管部门或者有关部门责令改正，
机关承办候选逐项核对
-/
def check_590508e1bd80_50 : Rule :=
  ⟨"旅行社违反本条例第二十八条第六项规定的，", "旅游主管部门", "有关部门", "责令改正"⟩
theorem rule_590508e1bd80_50 (e : Evidence) :
    review check_590508e1bd80_50 e = .found ↔ (e check_590508e1bd80_50).applicable = .yes ∧
      (documented check_590508e1bd80_50 e check_590508e1bd80_50.first ∨ documented check_590508e1bd80_50 e check_590508e1bd80_50.second) :=
  found_iff check_590508e1bd80_50 e
example : tests check_590508e1bd80_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三条（节选）　具体人数由村民会议或者村民代表会议根据本村实际情况讨论决定。
会议承办候选逐项核对
-/
def check_444f7ceef8f3_3 : Rule :=
  ⟨"具体人数", "村民会议", "村民代表会议", "根据本村实际情况讨论决定"⟩
theorem rule_444f7ceef8f3_3 (e : Evidence) :
    review check_444f7ceef8f3_3 e = .found ↔ (e check_444f7ceef8f3_3).applicable = .yes ∧
      (documented check_444f7ceef8f3_3 e check_444f7ceef8f3_3.first ∨ documented check_444f7ceef8f3_3 e check_444f7ceef8f3_3.second) :=
  found_iff check_444f7ceef8f3_3 e
example : tests check_444f7ceef8f3_3 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二十五条（节选）　本条例规定的行政处罚，由县级以上渔业行政主管部门或者其所属的水产苗种管理机构决定。
机关承办候选逐项核对
-/
def check_24cfc3f36006_25 : Rule :=
  ⟨"本条例规定的行政处罚，", "县级以上渔业行政主管部门", "其所属的水产苗种管理机构", "决定"⟩
theorem rule_24cfc3f36006_25 (e : Evidence) :
    review check_24cfc3f36006_25 e = .found ↔ (e check_24cfc3f36006_25).applicable = .yes ∧
      (documented check_24cfc3f36006_25 e check_24cfc3f36006_25.first ∨ documented check_24cfc3f36006_25 e check_24cfc3f36006_25.second) :=
  found_iff check_24cfc3f36006_25 e
example : tests check_24cfc3f36006_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十七条（节选）　自然资源主管部门未按照规定时间办理有关勘查和采矿登记手续的，其直接责任人员由其所在单位或上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_4d35f96b8c0c_47 : Rule :=
  ⟨"自然资源主管部门未按照规定时间办理有关勘查和采矿登记手续的，其直接责任人员", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_4d35f96b8c0c_47 (e : Evidence) :
    review check_4d35f96b8c0c_47 e = .found ↔ (e check_4d35f96b8c0c_47).applicable = .yes ∧
      (documented check_4d35f96b8c0c_47 e check_4d35f96b8c0c_47.first ∨ documented check_4d35f96b8c0c_47 e check_4d35f96b8c0c_47.second) :=
  found_iff check_4d35f96b8c0c_47 e
example : tests check_4d35f96b8c0c_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第五十一条（节选）　有关部门和单位未按照本条例规定提供公共信用信息的，由其上级主管部门或者社会信用主管部门依照管理权限进行约谈，
机关承办候选逐项核对
-/
def check_3605e77d032a_51 : Rule :=
  ⟨"有关部门和单位未按照本条例规定提供公共信用信息的，", "其上级主管部门", "社会信用主管部门", "依照管理权限进行约谈"⟩
theorem rule_3605e77d032a_51 (e : Evidence) :
    review check_3605e77d032a_51 e = .found ↔ (e check_3605e77d032a_51).applicable = .yes ∧
      (documented check_3605e77d032a_51 e check_3605e77d032a_51.first ∨ documented check_3605e77d032a_51 e check_3605e77d032a_51.second) :=
  found_iff check_3605e77d032a_51 e
example : tests check_3605e77d032a_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十六条（节选）　卫生健康部门和其他有关部门未履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上一级人民政府有关部门责令改正，
机关承办候选逐项核对
-/
def check_d502d5820df7_16 : Rule :=
  ⟨"卫生健康部门和其他有关部门未履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊的，", "本级人民政府", "上一级人民政府有关部门", "责令改正"⟩
theorem rule_d502d5820df7_16 (e : Evidence) :
    review check_d502d5820df7_16 e = .found ↔ (e check_d502d5820df7_16).applicable = .yes ∧
      (documented check_d502d5820df7_16 e check_d502d5820df7_16.first ∨ documented check_d502d5820df7_16 e check_d502d5820df7_16.second) :=
  found_iff check_d502d5820df7_16 e
example : tests check_d502d5820df7_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五十一条（节选）　擅自改变公共养老设施用途的，由有关主管部门或者所在地人民政府责令改正。
机关承办候选逐项核对
-/
def check_02b3454c6206_51 : Rule :=
  ⟨"擅自改变公共养老设施用途的，", "有关主管部门", "所在地人民政府", "责令改正"⟩
theorem rule_02b3454c6206_51 (e : Evidence) :
    review check_02b3454c6206_51 e = .found ↔ (e check_02b3454c6206_51).applicable = .yes ∧
      (documented check_02b3454c6206_51 e check_02b3454c6206_51.first ∨ documented check_02b3454c6206_51 e check_02b3454c6206_51.second) :=
  found_iff check_02b3454c6206_51 e
example : tests check_02b3454c6206_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
