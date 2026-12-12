import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十一条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_5839faa4836e_11 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_5839faa4836e_11 (x : Request) :
    basis check_5839faa4836e_11 x = .allowed ↔ established check_5839faa4836e_11 x :=
  basis_iff check_5839faa4836e_11 x
example : tests check_5839faa4836e_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十二条（节选）　市人民政府和市人民代表大会各专门委员会可以向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_5839faa4836e_52 : Rule := ⟨.may, none, some "市人民政府和市人民代表大会各专门委员会", "向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案"⟩
theorem rule_5839faa4836e_52 (x : Request) :
    basis check_5839faa4836e_52 x = .allowed ↔ established check_5839faa4836e_52 x :=
  basis_iff check_5839faa4836e_52 x
example : tests check_5839faa4836e_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十二条（节选）　国家机关工作人员因实施不文明行为受到行政处罚且拒不履行处罚决定的，作出处罚决定的机关可以将有关情况通报其所在单位。
条件许可行为
-/
def check_7ba15b4c85b7_32 : Rule := ⟨.may, some "国家机关工作人员因实施不文明行为受到行政处罚且拒不履行处罚决定的", some "作出处罚决定的机关", "将有关情况通报其所在单位"⟩
theorem rule_7ba15b4c85b7_32 (x : Request) :
    basis check_7ba15b4c85b7_32 x = .allowed ↔ established check_7ba15b4c85b7_32 x :=
  basis_iff check_7ba15b4c85b7_32 x
example : tests check_7ba15b4c85b7_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十三条（节选）　任何单位和个人有权对不文明行为予以劝阻和举报。
主体权利行使
-/
def check_7ba15b4c85b7_33 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为予以劝阻和举报"⟩
theorem rule_7ba15b4c85b7_33 (x : Request) :
    basis check_7ba15b4c85b7_33 x = .entitled ↔ established check_7ba15b4c85b7_33 x :=
  basis_iff check_7ba15b4c85b7_33 x
example : tests check_7ba15b4c85b7_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第九条（节选）　任何单位和个人有权举报投诉破坏淇河生态环境和基础设施的行为。
主体权利行使
-/
def check_b57c8a14ed80_9 : Rule := ⟨.right, none, some "任何单位和个人", "举报投诉破坏淇河生态环境和基础设施的行为"⟩
theorem rule_b57c8a14ed80_9 (x : Request) :
    basis check_b57c8a14ed80_9 x = .entitled ↔ established check_b57c8a14ed80_9 x :=
  basis_iff check_b57c8a14ed80_9 x
example : tests check_b57c8a14ed80_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
