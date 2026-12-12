import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第八条（节选）　供水企业新建、改建、扩建饮用水供水设施，其选址应当符合卫生要求，并征求卫生主管部门的意见。
并列行为核对
-/
def check_16538e860a12_8 : Rule := ⟨"供水企业新建、改建、扩建饮用水供水设施，其选址", "符合卫生要求", .none, "征求卫生主管部门的意见"⟩
theorem rule_16538e860a12_8 (e : Evidence) :
    review check_16538e860a12_8 e = .met ↔ fulfilled check_16538e860a12_8 e :=
  met_iff check_16538e860a12_8 e
example : tests check_16538e860a12_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十一条（节选）　供水工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并遵守供水设施建设有关国家、行业标准和规范。
并列行为核对
-/
def check_16538e860a12_11 : Rule := ⟨"供水工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "遵守供水设施建设有关国家、行业标准和规范"⟩
theorem rule_16538e860a12_11 (e : Evidence) :
    review check_16538e860a12_11 e = .met ↔ fulfilled check_16538e860a12_11 e :=
  met_iff check_16538e860a12_11 e
example : tests check_16538e860a12_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第八条（节选）　公共停车场建设实行市、镇分级建设、分级管理，市、镇人民政府应当投入资金保障公共停车场建设，并制定政策支持社会力量投资建设公共停车场。
并列行为核对
-/
def check_f0c272dc9683_8 : Rule := ⟨"公共停车场建设实行市、镇分级建设、分级管理，市、镇人民政府", "投入资金保障公共停车场建设", .none, "制定政策支持社会力量投资建设公共停车场"⟩
theorem rule_f0c272dc9683_8 (e : Evidence) :
    review check_f0c272dc9683_8 e = .met ↔ fulfilled check_f0c272dc9683_8 e :=
  met_iff check_f0c272dc9683_8 e
example : tests check_f0c272dc9683_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十一条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b88b5d80b6ad_21 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b88b5d80b6ad_21 (e : Evidence) :
    review check_b88b5d80b6ad_21 e = .met ↔ fulfilled check_b88b5d80b6ad_21 e :=
  met_iff check_b88b5d80b6ad_21 e
example : tests check_b88b5d80b6ad_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十四条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b88b5d80b6ad_34 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b88b5d80b6ad_34 (e : Evidence) :
    review check_b88b5d80b6ad_34 e = .met ↔ fulfilled check_b88b5d80b6ad_34 e :=
  met_iff check_b88b5d80b6ad_34 e
example : tests check_b88b5d80b6ad_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十五条（节选）　餐饮、酒店、汽车修理、洗车、美容美发、加油站、农贸市场、屠宰场、食品加工等经营单位以及建设项目施工的排水户，应当按照国家和地方技术规范建设相应的隔油池、油水分离器、沉淀池、毛发收集器等预处理设施，并定期清疏，
并列时效核对
-/
def check_90f6773ccffc_25 : Rule := ⟨"餐饮、酒店、汽车修理、洗车、美容美发、加油站、农贸市场、屠宰场、食品加工等经营单位以及建设项目施工的排水户，", "按照国家和地方技术规范建设相应的隔油池、油水分离器、沉淀池、毛发收集器等预处理设施", .timing "定期", "清疏"⟩
theorem rule_90f6773ccffc_25 (e : Evidence) :
    review check_90f6773ccffc_25 e = .met ↔ fulfilled check_90f6773ccffc_25 e :=
  met_iff check_90f6773ccffc_25 e
example : tests check_90f6773ccffc_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三十二条（节选）　城乡规划应当保持自然水系结构的完整性，结合城市防洪排涝和改善水环境的需要，实行最小河湖水面率控制，并逐步提升城市水面率。
并列行为核对
-/
def check_a0789d8a85d8_32 : Rule := ⟨"城乡规划", "保持自然水系结构的完整性，结合城市防洪排涝和改善水环境的需要，实行最小河湖水面率控制", .none, "逐步提升城市水面率"⟩
theorem rule_a0789d8a85d8_32 (e : Evidence) :
    review check_a0789d8a85d8_32 e = .met ↔ fulfilled check_a0789d8a85d8_32 e :=
  met_iff check_a0789d8a85d8_32 e
example : tests check_a0789d8a85d8_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
