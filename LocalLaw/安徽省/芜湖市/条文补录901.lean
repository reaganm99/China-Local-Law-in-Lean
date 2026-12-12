import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十八条（节选）　城市管理部门可以依法实施与相对集中行政处罚权有关的行政强制措施。
主体许可行为
-/
def check_f4b7ae0af577_28 : Rule := ⟨.may, none, some "城市管理部门", "依法实施与相对集中行政处罚权有关的行政强制措施"⟩
theorem rule_f4b7ae0af577_28 (x : Request) :
    basis check_f4b7ae0af577_28 x = .allowed ↔ established check_f4b7ae0af577_28 x :=
  basis_iff check_f4b7ae0af577_28 x
example : tests check_f4b7ae0af577_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第三十九条（节选）　市人民政府可以制定城市管理方面的具体办法。
主体许可行为
-/
def check_f4b7ae0af577_39 : Rule := ⟨.may, none, some "市人民政府", "制定城市管理方面的具体办法"⟩
theorem rule_f4b7ae0af577_39 (x : Request) :
    basis check_f4b7ae0af577_39 x = .allowed ↔ established check_f4b7ae0af577_39 x :=
  basis_iff check_f4b7ae0af577_39 x
example : tests check_f4b7ae0af577_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十三条（节选）　市、县（市）区人民政府城市管理部门有权对管辖范围内的建筑垃圾排放、运输、消纳、利用单位进行现场检查。
主体权利行使
-/
def check_307eb7b3cb39_23 : Rule := ⟨.right, none, some "市、县（市）区人民政府城市管理部门", "对管辖范围内的建筑垃圾排放、运输、消纳、利用单位进行现场检查"⟩
theorem rule_307eb7b3cb39_23 (x : Request) :
    basis check_307eb7b3cb39_23 x = .entitled ↔ established check_307eb7b3cb39_23 x :=
  basis_iff check_307eb7b3cb39_23 x
example : tests check_307eb7b3cb39_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第二十二条（节选）　任何单位和个人有权对破坏、污染河道的行为进行投诉、举报。
主体权利行使
-/
def check_f9994dfa1545_22 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、污染河道的行为进行投诉、举报"⟩
theorem rule_f9994dfa1545_22 (x : Request) :
    basis check_f9994dfa1545_22 x = .entitled ↔ established check_f9994dfa1545_22 x :=
  basis_iff check_f9994dfa1545_22 x
example : tests check_f9994dfa1545_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第二十八条（节选）　任何单位和个人有权劝阻、举报瓶装燃气经营、使用中的违法行为。
主体权利行使
-/
def check_ad0bf28ba75d_28 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、举报瓶装燃气经营、使用中的违法行为"⟩
theorem rule_ad0bf28ba75d_28 (x : Request) :
    basis check_ad0bf28ba75d_28 x = .entitled ↔ established check_ad0bf28ba75d_28 x :=
  basis_iff check_ad0bf28ba75d_28 x
example : tests check_ad0bf28ba75d_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第十三条（节选）　生活垃圾分类收集、运输单位发现交付的生活垃圾不符合分类标准的，可以要求管理责任人改正；
条件许可行为
-/
def check_2488ea1ba969_13 : Rule := ⟨.may, some "生活垃圾分类收集、运输单位发现交付的生活垃圾不符合分类标准的", none, "要求管理责任人改正"⟩
theorem rule_2488ea1ba969_13 (x : Request) :
    basis check_2488ea1ba969_13 x = .allowed ↔ established check_2488ea1ba969_13 x :=
  basis_iff check_2488ea1ba969_13 x
example : tests check_2488ea1ba969_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第七条（节选）　市和有关县（区）人民政府文化主管部门、工业经济行政主管部门可以委托本行政区域内的芜湖铁画行业促进机构办理有关芜湖铁画保护和发展的具体事务。
主体许可行为
-/
def check_6c5f913967a1_7 : Rule := ⟨.may, none, some "市和有关县（区）人民政府文化主管部门、工业经济行政主管部门", "委托本行政区域内的芜湖铁画行业促进机构办理有关芜湖铁画保护和发展的具体事务"⟩
theorem rule_6c5f913967a1_7 (x : Request) :
    basis check_6c5f913967a1_7 x = .allowed ↔ established check_6c5f913967a1_7 x :=
  basis_iff check_6c5f913967a1_7 x
example : tests check_6c5f913967a1_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
