import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十二条（节选）　排放油烟的餐饮店，应当安装油烟净化设施并保持正常使用，
并列行为核对
-/
def check_0667f4dd3dec_42 : Rule := ⟨"排放油烟的餐饮店，", "安装油烟净化设施", .none, "保持正常使用"⟩
theorem rule_0667f4dd3dec_42 (e : Evidence) :
    review check_0667f4dd3dec_42 e = .met ↔ fulfilled check_0667f4dd3dec_42 e :=
  met_iff check_0667f4dd3dec_42 e
example : tests check_0667f4dd3dec_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十八条（节选）　县（市、区）人民政府应当确定网格员薪酬、补助标准，建立薪酬正常增长机制、绩效奖励机制和工作补助机制，逐步提高专、兼职网格员薪酬待遇、补助，并将专职网格员逐步纳入社区工作者队伍管理。
并列行为核对
-/
def check_0b076f2f1946_28 : Rule := ⟨"县（市、区）人民政府", "确定网格员薪酬、补助标准，建立薪酬正常增长机制、绩效奖励机制和工作补助机制，逐步提高专、兼职网格员薪酬待遇、补助", .none, "将专职网格员逐步纳入社区工作者队伍管理"⟩
theorem rule_0b076f2f1946_28 (e : Evidence) :
    review check_0b076f2f1946_28 e = .met ↔ fulfilled check_0b076f2f1946_28 e :=
  met_iff check_0b076f2f1946_28 e
example : tests check_0b076f2f1946_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十一条（节选）　市、县（市、区）人民政府应当公布饮用水水源地名录，并按照要求开展水源地规范化建设，
并列行为核对
-/
def check_a86f8e2c5bfa_11 : Rule := ⟨"市、县（市、区）人民政府", "公布饮用水水源地名录", .none, "按照要求开展水源地规范化建设"⟩
theorem rule_a86f8e2c5bfa_11 (e : Evidence) :
    review check_a86f8e2c5bfa_11 e = .met ↔ fulfilled check_a86f8e2c5bfa_11 e :=
  met_iff check_a86f8e2c5bfa_11 e
example : tests check_a86f8e2c5bfa_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十六条（节选）　市、县（市、区）人民政府应当在饮用水水源二级保护区内建设生活垃圾、生活污水收集转运设施，并对人口规模进行控制，
并列行为核对
-/
def check_a86f8e2c5bfa_16 : Rule := ⟨"市、县（市、区）人民政府", "在饮用水水源二级保护区内建设生活垃圾、生活污水收集转运设施", .none, "对人口规模进行控制"⟩
theorem rule_a86f8e2c5bfa_16 (e : Evidence) :
    review check_a86f8e2c5bfa_16 e = .met ↔ fulfilled check_a86f8e2c5bfa_16 e :=
  met_iff check_a86f8e2c5bfa_16 e
example : tests check_a86f8e2c5bfa_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
