import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十八条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_68191288a642_58 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_68191288a642_58 (x : Request) :
    basis check_68191288a642_58 x = .allowed ↔ established check_68191288a642_58 x :=
  basis_iff check_68191288a642_58 x
example : tests check_68191288a642_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十二条（节选）　市、旗县区人民政府可以通过长期租赁、弹性年期出让、先租后让、租让结合等方式保障小米加工销售建设用地供应。
主体许可行为
-/
def check_d2e50ce4c58f_22 : Rule := ⟨.may, none, some "市、旗县区人民政府", "通过长期租赁、弹性年期出让、先租后让、租让结合等方式保障小米加工销售建设用地供应"⟩
theorem rule_d2e50ce4c58f_22 (x : Request) :
    basis check_d2e50ce4c58f_22 x = .allowed ↔ established check_d2e50ce4c58f_22 x :=
  basis_iff check_d2e50ce4c58f_22 x
example : tests check_d2e50ce4c58f_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十七条（节选）　市、旗县区人民政府可以根据气象等实际情况调整供热起止时间。
主体许可行为
-/
def check_8cfeb20a30c7_17 : Rule := ⟨.may, none, some "市、旗县区人民政府", "根据气象等实际情况调整供热起止时间"⟩
theorem rule_8cfeb20a30c7_17 (x : Request) :
    basis check_8cfeb20a30c7_17 x = .allowed ↔ established check_8cfeb20a30c7_17 x :=
  basis_iff check_8cfeb20a30c7_17 x
example : tests check_8cfeb20a30c7_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十九条（节选）　热用户认为室内温度未达到规定温度的，可以向所在地供热主管部门投诉或者向供热企业申请入户测温。
条件许可行为
-/
def check_8cfeb20a30c7_29 : Rule := ⟨.may, some "热用户认为室内温度未达到规定温度的", none, "向所在地供热主管部门投诉或者向供热企业申请入户测温"⟩
theorem rule_8cfeb20a30c7_29 (x : Request) :
    basis check_8cfeb20a30c7_29 x = .allowed ↔ established check_8cfeb20a30c7_29 x :=
  basis_iff check_8cfeb20a30c7_29 x
example : tests check_8cfeb20a30c7_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三十六条（节选）　拒不改正的，可以责令限制生产、停产整治。
条件许可行为
-/
def check_ae57c8ed8677_36 : Rule := ⟨.may, some "拒不改正的", none, "责令限制生产、停产整治"⟩
theorem rule_ae57c8ed8677_36 (x : Request) :
    basis check_ae57c8ed8677_36 x = .allowed ↔ established check_ae57c8ed8677_36 x :=
  basis_iff check_ae57c8ed8677_36 x
example : tests check_ae57c8ed8677_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十五条（节选）　长城点段有利用单位的，可以确定该单位为保护机构。
条件许可行为
-/
def check_f87695877851_15 : Rule := ⟨.may, some "长城点段有利用单位的", none, "确定该单位为保护机构"⟩
theorem rule_f87695877851_15 (x : Request) :
    basis check_f87695877851_15 x = .allowed ↔ established check_f87695877851_15 x :=
  basis_iff check_f87695877851_15 x
example : tests check_f87695877851_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
