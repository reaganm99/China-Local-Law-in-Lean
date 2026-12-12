import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十二条（节选）　市、县和镇人民政府应当在编制国民经济和社会发展规划时，同步编制城市、镇的近期建设规划，有计划、分步骤地组织实施城乡规划，并报总体规划审批机关备案。
并列行为核对
-/
def check_8f1c9dab5d9a_22 : Rule := ⟨"市、县和镇人民政府", "在编制国民经济和社会发展规划时，同步编制城市、镇的近期建设规划，有计划、分步骤地组织实施城乡规划", .none, "报总体规划审批机关备案"⟩
theorem rule_8f1c9dab5d9a_22 (e : Evidence) :
    review check_8f1c9dab5d9a_22 e = .met ↔ fulfilled check_8f1c9dab5d9a_22 e :=
  met_iff check_8f1c9dab5d9a_22 e
example : tests check_8f1c9dab5d9a_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第六条（节选）　市、县城镇排水主管部门应当会同发展改革、自然资源和规划等部门，根据国民经济和社会发展规划、国土空间规划、水污染防治规划和防洪规划编制城镇排水专项规划，报本级人民政府批准后实施，并报上一级城镇排水主管部门备案。
并列行为核对
-/
def check_2a9b5e9f7e0f_6 : Rule := ⟨"市、县城镇排水主管部门", "会同发展改革、自然资源和规划等部门，根据国民经济和社会发展规划、国土空间规划、水污染防治规划和防洪规划编制城镇排水专项规划，报本级人民政府批准后实施", .none, "报上一级城镇排水主管部门备案"⟩
theorem rule_2a9b5e9f7e0f_6 (e : Evidence) :
    review check_2a9b5e9f7e0f_6 e = .met ↔ fulfilled check_2a9b5e9f7e0f_6 e :=
  met_iff check_2a9b5e9f7e0f_6 e
example : tests check_2a9b5e9f7e0f_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第八条（节选）　从事建筑装饰装修的企业，应当依法取得相应的资质证书，并在其资质许可范围内从事建筑装饰装修活动。
并列行为核对
-/
def check_0ce9a52758d8_8 : Rule := ⟨"从事建筑装饰装修的企业，", "依法取得相应的资质证书", .none, "在其资质许可范围内从事建筑装饰装修活动"⟩
theorem rule_0ce9a52758d8_8 (e : Evidence) :
    review check_0ce9a52758d8_8 e = .met ↔ fulfilled check_0ce9a52758d8_8 e :=
  met_iff check_0ce9a52758d8_8 e
example : tests check_0ce9a52758d8_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十四条（节选）　为保证管线的安全使用需要修剪树木时，管线所属单位应当提前告知绿化行政主管部门，依据有关技术规范确定修剪方案，并在绿化行政主管部门监督下实施。
并列行为核对
-/
def check_846c0842bf23_24 : Rule := ⟨"为保证管线的安全使用需要修剪树木时，管线所属单位", "提前告知绿化行政主管部门，依据有关技术规范确定修剪方案", .none, "在绿化行政主管部门监督下实施"⟩
theorem rule_846c0842bf23_24 (e : Evidence) :
    review check_846c0842bf23_24 e = .met ↔ fulfilled check_846c0842bf23_24 e :=
  met_iff check_846c0842bf23_24 e
example : tests check_846c0842bf23_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
