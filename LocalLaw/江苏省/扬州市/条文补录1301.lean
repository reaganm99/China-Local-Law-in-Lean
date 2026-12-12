import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十六条（节选）　未组织竣工验收或者验收不合格的，不得再申请古城保护专项资金。
直接禁止行为
-/
def check_234192e19514_26 : Rule := ⟨.direct, "未组织竣工验收或者验收不合格的，", "", "再申请古城保护专项资金"⟩
theorem rule_234192e19514_26 (e : Evidence) :
    review check_234192e19514_26 e = .conflict ↔ conflictFacts check_234192e19514_26 e :=
  conflict_iff check_234192e19514_26 e
example : tests check_234192e19514_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十六条（节选）　职业学校和企业不得骗取、套取政府产教融合奖励、补助或者财政、金融、税收、用地等优惠。
直接禁止行为
-/
def check_ff80da77009e_26 : Rule := ⟨.direct, "职业学校和企业", "", "骗取、套取政府产教融合奖励、补助或者财政、金融、税收、用地等优惠"⟩
theorem rule_ff80da77009e_26 (e : Evidence) :
    review check_ff80da77009e_26 e = .conflict ↔ conflictFacts check_ff80da77009e_26 e :=
  conflict_iff check_ff80da77009e_26 e
example : tests check_ff80da77009e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十五条（节选）　行业协会商会不得强制或者变相强制市场主体入会。
直接禁止行为
-/
def check_e58a39aaac9d_25 : Rule := ⟨.direct, "行业协会商会", "", "强制或者变相强制市场主体入会"⟩
theorem rule_e58a39aaac9d_25 (e : Evidence) :
    review check_e58a39aaac9d_25 e = .conflict ↔ conflictFacts check_e58a39aaac9d_25 e :=
  conflict_iff check_e58a39aaac9d_25 e
example : tests check_e58a39aaac9d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十六条（节选）　建设单位与前期物业服务企业在承接查验中不得恶意串通、弄虚作假、损害业主的合法权益。
直接禁止行为
-/
def check_e2d6534afc19_26 : Rule := ⟨.direct, "建设单位与前期物业服务企业在承接查验中", "", "恶意串通、弄虚作假、损害业主的合法权益"⟩
theorem rule_e2d6534afc19_26 (e : Evidence) :
    review check_e2d6534afc19_26 e = .conflict ↔ conflictFacts check_e2d6534afc19_26 e :=
  conflict_iff check_e2d6534afc19_26 e
example : tests check_e2d6534afc19_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十七条（节选）　公园内禁止设立为特定群体服务的会所、会馆等非公益性场所。
直接禁止行为
-/
def check_8f2a63b7cb35_37 : Rule := ⟨.direct, "公园内", "", "设立为特定群体服务的会所、会馆等非公益性场所"⟩
theorem rule_8f2a63b7cb35_37 (e : Evidence) :
    review check_8f2a63b7cb35_37 e = .conflict ↔ conflictFacts check_8f2a63b7cb35_37 e :=
  conflict_iff check_8f2a63b7cb35_37 e
example : tests check_8f2a63b7cb35_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十九条（节选）　城市建设不得擅自填堵原有河道沟叉、贮水湖塘和废除原有防洪围堤。
擅自行为限制
-/
def check_dbd6dfd775c8_29 : Rule := ⟨.unilateral, "城市建设", "擅自", "填堵原有河道沟叉、贮水湖塘和废除原有防洪围堤"⟩
theorem rule_dbd6dfd775c8_29 (e : Evidence) :
    review check_dbd6dfd775c8_29 e = .conflict ↔ conflictFacts check_dbd6dfd775c8_29 e :=
  conflict_iff check_dbd6dfd775c8_29 e
example : tests check_dbd6dfd775c8_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十九条（节选）　旅游、餐饮、住宿等服务提供者不得主动提供一次性用品。
直接禁止行为
-/
def check_de53272b50a8_19 : Rule := ⟨.direct, "旅游、餐饮、住宿等服务提供者", "", "主动提供一次性用品"⟩
theorem rule_de53272b50a8_19 (e : Evidence) :
    review check_de53272b50a8_19 e = .conflict ↔ conflictFacts check_de53272b50a8_19 e :=
  conflict_iff check_de53272b50a8_19 e
example : tests check_de53272b50a8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十九条（节选）　蜀冈西峰生态公园、维扬广场、万花园等永久性绿地不得随意变动或者另作他用；
直接禁止行为
-/
def check_d20a6d265fb1_19 : Rule := ⟨.direct, "蜀冈西峰生态公园、维扬广场、万花园等永久性绿地", "", "随意变动或者另作他用"⟩
theorem rule_d20a6d265fb1_19 (e : Evidence) :
    review check_d20a6d265fb1_19 e = .conflict ↔ conflictFacts check_d20a6d265fb1_19 e :=
  conflict_iff check_d20a6d265fb1_19 e
example : tests check_d20a6d265fb1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
