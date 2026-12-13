import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十四条（节选）　凡在我省行政区域内的国有、集体投资或者参与投资的建设工程（含新建、改建、扩建），除国家和省人民政府另有规定的外，应当实行招标投标。
义务分支的明文例外
-/
def check_5ef6de54a6c4_14 : Rule :=
  ⟨"凡在我省行政区域内的国有、集体投资或者参与投资的建设工程（含新建、改建、扩建），除国家和省人民政府另有规定的外，应当实行招标投标。", "应当实行招标投标", "国家和省人民政府另有规定的", .duty⟩
theorem rule_5ef6de54a6c4_14 (e : Evidence) :
    (review check_5ef6de54a6c4_14 e = .setAside ↔ e.generalCase check_5ef6de54a6c4_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_5ef6de54a6c4_14.exception = .yes) ∧
    (e.generalCase check_5ef6de54a6c4_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_5ef6de54a6c4_14.exception = .no → review check_5ef6de54a6c4_14 e = active check_5ef6de54a6c4_14 e) :=
  ⟨exception_iff check_5ef6de54a6c4_14 e, ordinary check_5ef6de54a6c4_14 e⟩
example : tests check_5ef6de54a6c4_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十四条（节选）　丧属无火化证的，死者生前所在单位和有关部门不得发放丧葬费、抚恤费，但允许土葬的除外。
禁止分支的明文例外
-/
def check_4491ad461c80_14 : Rule :=
  ⟨"丧属无火化证的，死者生前所在单位和有关部门不得发放丧葬费、抚恤费，但允许土葬的除外。", "丧属无火化证的，死者生前所在单位和有关部门不得发放丧葬费、抚恤费", "允许土葬的", .ban⟩
theorem rule_4491ad461c80_14 (e : Evidence) :
    (review check_4491ad461c80_14 e = .setAside ↔ e.generalCase check_4491ad461c80_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4491ad461c80_14.exception = .yes) ∧
    (e.generalCase check_4491ad461c80_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4491ad461c80_14.exception = .no → review check_4491ad461c80_14 e = active check_4491ad461c80_14 e) :=
  ⟨exception_iff check_4491ad461c80_14 e, ordinary check_4491ad461c80_14 e⟩
example : tests check_4491ad461c80_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十三条（节选）　除法律、法规和国家另有规定外，市场信用信息提供单位应当经信用主体授权或者同意采集市场信用信息，并按照规定或者约定告知所采集信息的方式、内容、用途以及信用主体享有的权利和承担的义务等。
义务分支的明文例外
-/
def check_646339c1cae0_13 : Rule :=
  ⟨"除法律、法规和国家另有规定外，市场信用信息提供单位应当经信用主体授权或者同意采集市场信用信息，并按照规定或者约定告知所采集信息的方式、内容、用途以及信用主体享有的权利和承担的义务等。", "市场信用信息提供单位应当经信用主体授权或者同意采集市场信用信息，并按照规定或者约定告知所采集信息的方式、内容、用途以及信用主体享有的权利和承担的义务等", "法律、法规和国家另有规定", .duty⟩
theorem rule_646339c1cae0_13 (e : Evidence) :
    (review check_646339c1cae0_13 e = .setAside ↔ e.generalCase check_646339c1cae0_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_646339c1cae0_13.exception = .yes) ∧
    (e.generalCase check_646339c1cae0_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_646339c1cae0_13.exception = .no → review check_646339c1cae0_13 e = active check_646339c1cae0_13 e) :=
  ⟨exception_iff check_646339c1cae0_13 e, ordinary check_646339c1cae0_13 e⟩
example : tests check_646339c1cae0_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
