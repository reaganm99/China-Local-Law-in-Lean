import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十七条（节选）　自治区人民政府司法行政部门应当按照年度编制司法鉴定机构和司法鉴定人名册，及时更新电子版名册进行动态管理，并予以公告；
并列行为核对
-/
def check_31a6894971ec_37 : Rule := ⟨"自治区人民政府司法行政部门", "按照年度编制司法鉴定机构和司法鉴定人名册，及时更新电子版名册进行动态管理", .none, "予以公告"⟩
theorem rule_31a6894971ec_37 (e : Evidence) :
    review check_31a6894971ec_37 e = .met ↔ fulfilled check_31a6894971ec_37 e :=
  met_iff check_31a6894971ec_37 e
example : tests check_31a6894971ec_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十七条（节选）　城市管理综合执法部门应当规范执法流程，依法制定行政处罚裁量基准并向社会公布，
并列公开核对
-/
def check_168518b7c9d2_17 : Rule := ⟨"城市管理综合执法部门", "规范执法流程，依法制定行政处罚裁量基准", .audience "向社会", "公布"⟩
theorem rule_168518b7c9d2_17 (e : Evidence) :
    review check_168518b7c9d2_17 e = .met ↔ fulfilled check_168518b7c9d2_17 e :=
  met_iff check_168518b7c9d2_17 e
example : tests check_168518b7c9d2_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十一条（节选）　学校、幼儿园、托儿所应当配备符合国家标准的教学、生活设施、场所，并定期检查、维修，
并列时效核对
-/
def check_8874921c0d76_21 : Rule := ⟨"学校、幼儿园、托儿所", "配备符合国家标准的教学、生活设施、场所", .timing "定期", "检查、维修"⟩
theorem rule_8874921c0d76_21 (e : Evidence) :
    review check_8874921c0d76_21 e = .met ↔ fulfilled check_8874921c0d76_21 e :=
  met_iff check_8874921c0d76_21 e
example : tests check_8874921c0d76_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
