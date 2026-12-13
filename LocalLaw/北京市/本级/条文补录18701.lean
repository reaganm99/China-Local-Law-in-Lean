import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十条（节选）　市人大常委会任命的下列国家机关工作人员，由市人大常委会颁发任命书，任命书由市人大常委会主任署名。（一）市人大常委会副秘书长和各工作机构的主任、副主任。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95b0e28bf0f0_20 : Rule :=
  ⟨"市人大常委会任命的下列国家机关工作人员，由市人大常委会颁发任命书，任命书由市人大常委会主任署名。", .includeItem, ["市人大常委会副秘书长和各工作机构的主任、副主任。"]⟩
theorem rule_95b0e28bf0f0_20 (e : Evidence) :
    review check_95b0e28bf0f0_20 1 e = positive check_95b0e28bf0f0_20.mode ↔
    e.scope check_95b0e28bf0f0_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95b0e28bf0f0_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95b0e28bf0f0_20 1 e
set_option maxRecDepth 4096 in
example : tests check_95b0e28bf0f0_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95b0e28bf0f0_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十四条（节选）　常务委员会结合预算草案、预算调整方案、决算草案的审查和批准以及预算执行的监督，规范政府债务有关报表的编报，推动市人民政府加强政府债务管理：（一）在上年度政府债务执行和决算情况表中，应当反映一般债务和专项债务的限额和余额、债务年限、还本付息等情况；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c1a93b6a9d2c_74 : Rule :=
  ⟨"常务委员会结合预算草案、预算调整方案、决算草案的审查和批准以及预算执行的监督，规范政府债务有关报表的编报，推动市人民政府加强政府债务管理：", .includeItem, ["在上年度政府债务执行和决算情况表中，应当反映一般债务和专项债务的限额和余额、债务年限、还本付息等情况；"]⟩
theorem rule_c1a93b6a9d2c_74 (e : Evidence) :
    review check_c1a93b6a9d2c_74 1 e = positive check_c1a93b6a9d2c_74.mode ↔
    e.scope check_c1a93b6a9d2c_74.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_74 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c1a93b6a9d2c_74 1 e
set_option maxRecDepth 4096 in
example : tests check_c1a93b6a9d2c_74 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c1a93b6a9d2c_74 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十六条（节选）　市、区疾病预防控制机构应当采取下列措施，提升专业技术能力：（一）加强专业化、标准化流行病学调查队伍建设；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0d3c410d074_16 : Rule :=
  ⟨"市、区疾病预防控制机构应当采取下列措施，提升专业技术能力：", .duty, ["加强专业化、标准化流行病学调查队伍建设；"]⟩
theorem rule_d0d3c410d074_16 (e : Evidence) :
    review check_d0d3c410d074_16 1 e = positive check_d0d3c410d074_16.mode ↔
    e.scope check_d0d3c410d074_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0d3c410d074_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0d3c410d074_16 1 e
set_option maxRecDepth 4096 in
example : tests check_d0d3c410d074_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0d3c410d074_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
