import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第二十一条（节选）　市、区(市)农业行政管理部门和乡级人民政府的工作人员滥用职权、玩忽职守,造成农村集体资产损失的,应当依法赔偿,并由有关部门对直接责任人员给予行政处分;
明确要求的主语或事项与履行记录
-/
def check_1673aa77b109_21 : Rule :=
  ⟨"市、区(市)农业行政管理部门和乡级人民政府的工作人员滥用职权、玩忽职守,造成农村集体资产损失的,", .subject, "应当依法赔偿,并由有关部门对直接责任人员给予行政处分"⟩
theorem rule_1673aa77b109_21 (e : Evidence) :
    review check_1673aa77b109_21 e = .supports ↔ e.scope check_1673aa77b109_21.lead = .yes ∧
      e.subject check_1673aa77b109_21.lead = .yes ∧ frameMatches check_1673aa77b109_21 e = .yes ∧ e.excepted = .no ∧
      found check_1673aa77b109_21 e true = true ∧ found check_1673aa77b109_21 e false = false :=
  support_iff check_1673aa77b109_21 e
example : tests check_1673aa77b109_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十一条（节选）　用人单位和公共场所管理单位接到本单位或者其管理的公共场所发生性骚扰、非法搜查妇女身体或者非法限制妇女人身自由等人身权利受侵害的投诉，应当依法及时制止、处理。
明确要求的主语或事项与履行记录
-/
def check_aecad8dee743_41 : Rule :=
  ⟨"用人单位和公共场所管理单位接到本单位或者其管理的公共场所发生性骚扰、非法搜查妇女身体或者非法限制妇女人身自由等人身权利受侵害的投诉，", .subject, "应当依法及时制止、处理"⟩
theorem rule_aecad8dee743_41 (e : Evidence) :
    review check_aecad8dee743_41 e = .supports ↔ e.scope check_aecad8dee743_41.lead = .yes ∧
      e.subject check_aecad8dee743_41.lead = .yes ∧ frameMatches check_aecad8dee743_41 e = .yes ∧ e.excepted = .no ∧
      found check_aecad8dee743_41 e true = true ∧ found check_aecad8dee743_41 e false = false :=
  support_iff check_aecad8dee743_41 e
example : tests check_aecad8dee743_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十四条（节选）　经检测不合格的，应当及时告知献血者检测情况。
明确要求的前件与履行记录
-/
def check_64e46ae96f62_14 : Rule :=
  ⟨"经检测不合格的，", .condition, "应当及时告知献血者检测情况"⟩
theorem rule_64e46ae96f62_14 (e : Evidence) :
    review check_64e46ae96f62_14 e = .supports ↔ e.scope check_64e46ae96f62_14.lead = .yes ∧
      e.subject check_64e46ae96f62_14.lead = .yes ∧ frameMatches check_64e46ae96f62_14 e = .yes ∧ e.excepted = .no ∧
      found check_64e46ae96f62_14 e true = true ∧ found check_64e46ae96f62_14 e false = false :=
  support_iff check_64e46ae96f62_14 e
example : tests check_64e46ae96f62_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第十九条（节选）　畜禽屠宰厂代宰畜禽的，应当遵守价格行政主管部门的收费规定。
明确要求的前件与履行记录
-/
def check_9e90c60df0fb_19 : Rule :=
  ⟨"畜禽屠宰厂代宰畜禽的，", .condition, "应当遵守价格行政主管部门的收费规定"⟩
theorem rule_9e90c60df0fb_19 (e : Evidence) :
    review check_9e90c60df0fb_19 e = .supports ↔ e.scope check_9e90c60df0fb_19.lead = .yes ∧
      e.subject check_9e90c60df0fb_19.lead = .yes ∧ frameMatches check_9e90c60df0fb_19 e = .yes ∧ e.excepted = .no ∧
      found check_9e90c60df0fb_19 e true = true ∧ found check_9e90c60df0fb_19 e false = false :=
  support_iff check_9e90c60df0fb_19 e
example : tests check_9e90c60df0fb_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
