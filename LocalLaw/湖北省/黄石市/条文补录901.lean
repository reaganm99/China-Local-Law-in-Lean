import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十一条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_f063caa8ad81_11 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_f063caa8ad81_11 (x : Request) :
    basis check_f063caa8ad81_11 x = .allowed ↔ established check_f063caa8ad81_11 x :=
  basis_iff check_f063caa8ad81_11 x
example : tests check_f063caa8ad81_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十二条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_f063caa8ad81_32 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_f063caa8ad81_32 (x : Request) :
    basis check_f063caa8ad81_32 x = .allowed ↔ established check_f063caa8ad81_32 x :=
  basis_iff check_f063caa8ad81_32 x
example : tests check_f063caa8ad81_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十九条（节选）　重大节假日或者举办大型活动期间，可以在旅游景区、大型活动举办地等周边区域设置临时停车场。
条件许可行为
-/
def check_526414e6e088_19 : Rule := ⟨.may, some "重大节假日或者举办大型活动期间", none, "在旅游景区、大型活动举办地等周边区域设置临时停车场"⟩
theorem rule_526414e6e088_19 (x : Request) :
    basis check_526414e6e088_19 x = .allowed ↔ established check_526414e6e088_19 x :=
  basis_iff check_526414e6e088_19 x
example : tests check_526414e6e088_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十条（节选）　公共交通线路运营权期限届满未申请延续的，交通运输主管部门有权收回该公共交通线路运营权。
条件权利行使
-/
def check_80299e21f8eb_20 : Rule := ⟨.right, some "公共交通线路运营权期限届满未申请延续的", some "交通运输主管部门", "收回该公共交通线路运营权"⟩
theorem rule_80299e21f8eb_20 (x : Request) :
    basis check_80299e21f8eb_20 x = .entitled ↔ established check_80299e21f8eb_20 x :=
  basis_iff check_80299e21f8eb_20 x
example : tests check_80299e21f8eb_20 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十八条（节选）　工业遗产保护责任人不具备相应能力的，可以委托文物行政主管部门维护管理。
条件许可行为
-/
def check_50efdab57984_18 : Rule := ⟨.may, some "工业遗产保护责任人不具备相应能力的", none, "委托文物行政主管部门维护管理"⟩
theorem rule_50efdab57984_18 (x : Request) :
    basis check_50efdab57984_18 x = .allowed ↔ established check_50efdab57984_18 x :=
  basis_iff check_50efdab57984_18 x
example : tests check_50efdab57984_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十九条（节选）　尚不具备建设条件的，可以设置过渡性移动环保厕所。
条件许可行为
-/
def check_87aa5a181f3a_39 : Rule := ⟨.may, some "尚不具备建设条件的", none, "设置过渡性移动环保厕所"⟩
theorem rule_87aa5a181f3a_39 (x : Request) :
    basis check_87aa5a181f3a_39 x = .allowed ↔ established check_87aa5a181f3a_39 x :=
  basis_iff check_87aa5a181f3a_39 x
example : tests check_87aa5a181f3a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十五条（节选）　因自然灾害或者突发事件导致较多房屋处于危险状态的，市、县（市）房地产行政主管部门或者区人民政府可以委托鉴定。
条件许可行为
-/
def check_706422380809_25 : Rule := ⟨.may, some "因自然灾害或者突发事件导致较多房屋处于危险状态的", some "市、县（市）房地产行政主管部门或者区人民政府", "委托鉴定"⟩
theorem rule_706422380809_25 (x : Request) :
    basis check_706422380809_25 x = .allowed ↔ established check_706422380809_25 x :=
  basis_iff check_706422380809_25 x
example : tests check_706422380809_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三十六条（节选）　举报内容经调查属实的，可以按规定给予褒扬激励。
条件许可行为
-/
def check_c5c7a528b6c9_36 : Rule := ⟨.may, some "举报内容经调查属实的", none, "按规定给予褒扬激励"⟩
theorem rule_c5c7a528b6c9_36 (x : Request) :
    basis check_c5c7a528b6c9_36 x = .allowed ↔ established check_c5c7a528b6c9_36 x :=
  basis_iff check_c5c7a528b6c9_36 x
example : tests check_c5c7a528b6c9_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
