import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三十七条（节选）　不具备协商条件的，可以依照有关规定实行政府定价或政府指导价。
条件许可行为
-/
def check_cb9c55c4cc90_37 : Rule := ⟨.may, some "不具备协商条件的", none, "依照有关规定实行政府定价或政府指导价"⟩
theorem rule_cb9c55c4cc90_37 (x : Request) :
    basis check_cb9c55c4cc90_37 x = .allowed ↔ established check_cb9c55c4cc90_37 x :=
  basis_iff check_cb9c55c4cc90_37 x
example : tests check_cb9c55c4cc90_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第六条（节选）　市容和环境卫生主管部门可以对反映情况属实的举报人给予奖励。
主体许可行为
-/
def check_b059d200837b_6 : Rule := ⟨.may, none, some "市容和环境卫生主管部门", "对反映情况属实的举报人给予奖励"⟩
theorem rule_b059d200837b_6 (x : Request) :
    basis check_b059d200837b_6 x = .allowed ↔ established check_b059d200837b_6 x :=
  basis_iff check_b059d200837b_6 x
example : tests check_b059d200837b_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十条（节选）　市容和环境卫生主管部门及有关单位可以采取信用管理、媒体曝光、挂牌整改、取消评先等方式督促辖区责任人履行责任。
主体许可行为
-/
def check_b059d200837b_10 : Rule := ⟨.may, none, some "市容和环境卫生主管部门及有关单位", "采取信用管理、媒体曝光、挂牌整改、取消评先等方式督促辖区责任人履行责任"⟩
theorem rule_b059d200837b_10 (x : Request) :
    basis check_b059d200837b_10 x = .allowed ↔ established check_b059d200837b_10 x :=
  basis_iff check_b059d200837b_10 x
example : tests check_b059d200837b_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十四条（节选）　公民有权对不文明行为进行劝导。
主体权利行使
-/
def check_1a007cf594d0_24 : Rule := ⟨.right, none, some "公民", "对不文明行为进行劝导"⟩
theorem rule_1a007cf594d0_24 (x : Request) :
    basis check_1a007cf594d0_24 x = .entitled ↔ established check_1a007cf594d0_24 x :=
  basis_iff check_1a007cf594d0_24 x
example : tests check_1a007cf594d0_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f5c889cb55a4_56 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_f5c889cb55a4_56 (x : Request) :
    basis check_f5c889cb55a4_56 x = .allowed ↔ established check_f5c889cb55a4_56 x :=
  basis_iff check_f5c889cb55a4_56 x
example : tests check_f5c889cb55a4_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十条（节选）　公安机关交通管理部门可以据此对违法的机动车驾驶人依法予以处罚；
主体许可行为
-/
def check_25e421d70eb8_20 : Rule := ⟨.may, none, some "公安机关交通管理部门", "据此对违法的机动车驾驶人依法予以处罚"⟩
theorem rule_25e421d70eb8_20 (x : Request) :
    basis check_25e421d70eb8_20 x = .allowed ↔ established check_25e421d70eb8_20 x :=
  basis_iff check_25e421d70eb8_20 x
example : tests check_25e421d70eb8_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
