import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十八条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_11f709295a9f_38 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_11f709295a9f_38 (e : Evidence) :
    review check_11f709295a9f_38 e = .met ↔ fulfilled check_11f709295a9f_38 e :=
  met_iff check_11f709295a9f_38 e
example : tests check_11f709295a9f_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第十六条（节选）　城市公园内市政建设应当纳入城市市政工程规划，统筹建设，并符合相关安全规范要求。
并列行为核对
-/
def check_946653ca0774_16 : Rule := ⟨"城市公园内市政建设", "纳入城市市政工程规划，统筹建设", .none, "符合相关安全规范要求"⟩
theorem rule_946653ca0774_16 (e : Evidence) :
    review check_946653ca0774_16 e = .met ↔ fulfilled check_946653ca0774_16 e :=
  met_iff check_946653ca0774_16 e
example : tests check_946653ca0774_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第十八条（节选）　户外广告、招牌、电子显示屏、灯箱、画廊、实物造型等户外设施，应当按照规定设置，并符合城市容貌标准。
并列行为核对
-/
def check_4aadcdb051c4_18 : Rule := ⟨"户外广告、招牌、电子显示屏、灯箱、画廊、实物造型等户外设施，", "按照规定设置", .none, "符合城市容貌标准"⟩
theorem rule_4aadcdb051c4_18 (e : Evidence) :
    review check_4aadcdb051c4_18 e = .met ↔ fulfilled check_4aadcdb051c4_18 e :=
  met_iff check_4aadcdb051c4_18 e
example : tests check_4aadcdb051c4_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十条（节选）　在临街建筑物、构筑物和公共设施上设置景观灯光设施，应当按照市、县（市、区）人民政府的规定进行，符合节能环保要求，并保持完好、整洁、美观。
并列行为核对
-/
def check_4aadcdb051c4_20 : Rule := ⟨"在临街建筑物、构筑物和公共设施上设置景观灯光设施，", "按照市、县（市、区）人民政府的规定进行，符合节能环保要求", .none, "保持完好、整洁、美观"⟩
theorem rule_4aadcdb051c4_20 (e : Evidence) :
    review check_4aadcdb051c4_20 e = .met ↔ fulfilled check_4aadcdb051c4_20 e :=
  met_iff check_4aadcdb051c4_20 e
example : tests check_4aadcdb051c4_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十六条（节选）　从事早间、夜间小商品、农副产品和餐饮服务的经营者，应当在规定的时间和划定的位置摆摊经营，并保持场地整洁、有序，
并列行为核对
-/
def check_4aadcdb051c4_26 : Rule := ⟨"从事早间、夜间小商品、农副产品和餐饮服务的经营者，", "在规定的时间和划定的位置摆摊经营", .none, "保持场地整洁、有序"⟩
theorem rule_4aadcdb051c4_26 (e : Evidence) :
    review check_4aadcdb051c4_26 e = .met ↔ fulfilled check_4aadcdb051c4_26 e :=
  met_iff check_4aadcdb051c4_26 e
example : tests check_4aadcdb051c4_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第十八条（节选）　从事碎石、石材加工等活动，应当设置封闭车间，并采取洒水、喷淋等抑尘措施。
并列行为核对
-/
def check_0abd37a36a3b_18 : Rule := ⟨"从事碎石、石材加工等活动，", "设置封闭车间", .none, "采取洒水、喷淋等抑尘措施"⟩
theorem rule_0abd37a36a3b_18 (e : Evidence) :
    review check_0abd37a36a3b_18 e = .met ↔ fulfilled check_0abd37a36a3b_18 e :=
  met_iff check_0abd37a36a3b_18 e
example : tests check_0abd37a36a3b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
