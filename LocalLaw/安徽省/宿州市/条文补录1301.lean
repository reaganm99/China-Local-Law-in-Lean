import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第二十三条（节选）　政府投资建设和移交政府管理公园的管理用房和亭、台、楼、阁等园林建筑不得改变用途或者出租、出借给他人经营使用。
直接禁止行为
-/
def check_ad63e44c3c02_23 : Rule := ⟨.direct, "政府投资建设和移交政府管理公园的管理用房和亭、台、楼、阁等园林建筑", "", "改变用途或者出租、出借给他人经营使用"⟩
theorem rule_ad63e44c3c02_23 (e : Evidence) :
    review check_ad63e44c3c02_23 e = .conflict ↔ conflictFacts check_ad63e44c3c02_23 e :=
  conflict_iff check_ad63e44c3c02_23 e
example : tests check_ad63e44c3c02_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第二十四条（节选）　政府投资建设和移交政府管理的社区公园、游园和规模较小的专类公园，不得利用其园内场地举办商业性展览、演出活动。
直接禁止行为
-/
def check_ad63e44c3c02_24 : Rule := ⟨.direct, "政府投资建设和移交政府管理的社区公园、游园和规模较小的专类公园，", "", "利用其园内场地举办商业性展览、演出活动"⟩
theorem rule_ad63e44c3c02_24 (e : Evidence) :
    review check_ad63e44c3c02_24 e = .conflict ↔ conflictFacts check_ad63e44c3c02_24 e :=
  conflict_iff check_ad63e44c3c02_24 e
example : tests check_ad63e44c3c02_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第二十五条（节选）　政府投资建设和移交政府管理的公园内一般不得设置商业性户外广告；
直接禁止行为
-/
def check_ad63e44c3c02_25 : Rule := ⟨.direct, "政府投资建设和移交政府管理的公园内一般", "", "设置商业性户外广告"⟩
theorem rule_ad63e44c3c02_25 (e : Evidence) :
    review check_ad63e44c3c02_25 e = .conflict ↔ conflictFacts check_ad63e44c3c02_25 e :=
  conflict_iff check_ad63e44c3c02_25 e
example : tests check_ad63e44c3c02_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十四条（节选）　禁止将已分类的垃圾混合投放、混合收集、混合运输和混合处置。
直接禁止行为
-/
def check_224267fe70b0_24 : Rule := ⟨.direct, "", "", "将已分类的垃圾混合投放、混合收集、混合运输和混合处置"⟩
theorem rule_224267fe70b0_24 (e : Evidence) :
    review check_224267fe70b0_24 e = .conflict ↔ conflictFacts check_224267fe70b0_24 e :=
  conflict_iff check_224267fe70b0_24 e
example : tests check_224267fe70b0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第十六条（节选）　鼓励、推广和大力发展利用阳台、屋顶、立交桥等建筑物、构筑物的立体绿化，但不得侵害他人合法权益或者影响建筑物安全和公共安全。
直接禁止行为
-/
def check_1f22c159645e_16 : Rule := ⟨.direct, "鼓励、推广和大力发展利用阳台、屋顶、立交桥等建筑物、构筑物的立体绿化，但", "", "侵害他人合法权益或者影响建筑物安全和公共安全"⟩
theorem rule_1f22c159645e_16 (e : Evidence) :
    review check_1f22c159645e_16 e = .conflict ↔ conflictFacts check_1f22c159645e_16 e :=
  conflict_iff check_1f22c159645e_16 e
example : tests check_1f22c159645e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十六条（节选）　公园绿地、防护绿地、道路绿地、其他绿地内配套建设的公共建筑、设施，不得擅自扩建或者改变性质和用途。
擅自行为限制
-/
def check_1f22c159645e_26 : Rule := ⟨.unilateral, "公园绿地、防护绿地、道路绿地、其他绿地内配套建设的公共建筑、设施，", "擅自", "扩建或者改变性质和用途"⟩
theorem rule_1f22c159645e_26 (e : Evidence) :
    review check_1f22c159645e_26 e = .conflict ↔ conflictFacts check_1f22c159645e_26 e :=
  conflict_iff check_1f22c159645e_26 e
example : tests check_1f22c159645e_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十条（节选）　不得在非夹沟香稻米的包装、宣传上使用易产生误解和混淆的名称、地名或者标识以及可能误导消费者的文字或者图案标志。
直接禁止行为
-/
def check_5457261f9b26_10 : Rule := ⟨.direct, "", "", "在非夹沟香稻米的包装、宣传上使用易产生误解和混淆的名称、地名或者标识以及可能误导消费者的文字或者图案标志"⟩
theorem rule_5457261f9b26_10 (e : Evidence) :
    review check_5457261f9b26_10 e = .conflict ↔ conflictFacts check_5457261f9b26_10 e :=
  conflict_iff check_5457261f9b26_10 e
example : tests check_5457261f9b26_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十四条（节选）　政府投资建设的免费公共停车场，不得收取停车费用；
直接禁止行为
-/
def check_14f988fc7124_14 : Rule := ⟨.direct, "政府投资建设的免费公共停车场，", "", "收取停车费用"⟩
theorem rule_14f988fc7124_14 (e : Evidence) :
    review check_14f988fc7124_14 e = .conflict ↔ conflictFacts check_14f988fc7124_14 e :=
  conflict_iff check_14f988fc7124_14 e
example : tests check_14f988fc7124_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十八条（节选）　城市管理行政主管部门不得在法律、法规的规定之外增加市容维护责任人的义务。
直接禁止行为
-/
def check_14f988fc7124_28 : Rule := ⟨.direct, "城市管理行政主管部门", "", "在法律、法规的规定之外增加市容维护责任人的义务"⟩
theorem rule_14f988fc7124_28 (e : Evidence) :
    review check_14f988fc7124_28 e = .conflict ↔ conflictFacts check_14f988fc7124_28 e :=
  conflict_iff check_14f988fc7124_28 e
example : tests check_14f988fc7124_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
