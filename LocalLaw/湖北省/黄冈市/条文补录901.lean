import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十一条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定、修改、废止或者解释法规的立法建议。
主体许可行为
-/
def check_8d26e9c8970b_11 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定、修改、废止或者解释法规的立法建议"⟩
theorem rule_8d26e9c8970b_11 (x : Request) :
    basis check_8d26e9c8970b_11 x = .allowed ↔ established check_8d26e9c8970b_11 x :=
  basis_iff check_8d26e9c8970b_11 x
example : tests check_8d26e9c8970b_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十五条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_8d26e9c8970b_35 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_8d26e9c8970b_35 (x : Request) :
    basis check_8d26e9c8970b_35 x = .allowed ↔ established check_8d26e9c8970b_35 x :=
  basis_iff check_8d26e9c8970b_35 x
example : tests check_8d26e9c8970b_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十一条（节选）　调整属于国有资产的公共服务设施或者城乡社区公共资源用途时，可以优先用于养老服务。
条件许可行为
-/
def check_2fd93f15a258_11 : Rule := ⟨.may, some "调整属于国有资产的公共服务设施或者城乡社区公共资源用途时", none, "优先用于养老服务"⟩
theorem rule_2fd93f15a258_11 (x : Request) :
    basis check_2fd93f15a258_11 x = .allowed ↔ established check_2fd93f15a258_11 x :=
  basis_iff check_2fd93f15a258_11 x
example : tests check_2fd93f15a258_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第十条（节选）　村（居）民委员会可以通过制定村规民约、居民公约和完善土地承包合同等形式引导村（居）民积极参与古树名木的保护工作。
主体许可行为
-/
def check_0a9fe1ffa936_10 : Rule := ⟨.may, none, some "村（居）民委员会", "通过制定村规民约、居民公约和完善土地承包合同等形式引导村（居）民积极参与古树名木的保护工作"⟩
theorem rule_0a9fe1ffa936_10 (x : Request) :
    basis check_0a9fe1ffa936_10 x = .allowed ↔ established check_0a9fe1ffa936_10 x :=
  basis_iff check_0a9fe1ffa936_10 x
example : tests check_0a9fe1ffa936_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第十二条（节选）　涉及属于集体所有、私人所有的古树名木的，市、县（市、区）人民政府可以采取措施合理照顾有关单位、个人的利益。
条件许可行为
-/
def check_0a9fe1ffa936_12 : Rule := ⟨.may, some "涉及属于集体所有、私人所有的古树名木的", some "市、县（市、区）人民政府", "采取措施合理照顾有关单位、个人的利益"⟩
theorem rule_0a9fe1ffa936_12 (x : Request) :
    basis check_0a9fe1ffa936_12 x = .allowed ↔ established check_0a9fe1ffa936_12 x :=
  basis_iff check_0a9fe1ffa936_12 x
example : tests check_0a9fe1ffa936_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十五条（节选）　制止无效的，可以拒绝其乘车。
条件许可行为
-/
def check_828faf43a59b_35 : Rule := ⟨.may, some "制止无效的", none, "拒绝其乘车"⟩
theorem rule_828faf43a59b_35 (x : Request) :
    basis check_828faf43a59b_35 x = .allowed ↔ established check_828faf43a59b_35 x :=
  basis_iff check_828faf43a59b_35 x
example : tests check_828faf43a59b_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十八条（节选）　公民有权制止干扰驾驶员安全驾驶和其他危害公共安全的违法行为；
主体权利行使
-/
def check_828faf43a59b_38 : Rule := ⟨.right, none, some "公民", "制止干扰驾驶员安全驾驶和其他危害公共安全的违法行为"⟩
theorem rule_828faf43a59b_38 (x : Request) :
    basis check_828faf43a59b_38 x = .entitled ↔ established check_828faf43a59b_38 x :=
  basis_iff check_828faf43a59b_38 x
example : tests check_828faf43a59b_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十九条（节选）　符合城市公共交通设施用地条件的，可以以划拨、协议出让等方式供地。
条件许可行为
-/
def check_828faf43a59b_39 : Rule := ⟨.may, some "符合城市公共交通设施用地条件的", none, "以划拨、协议出让等方式供地"⟩
theorem rule_828faf43a59b_39 (x : Request) :
    basis check_828faf43a59b_39 x = .allowed ↔ established check_828faf43a59b_39 x :=
  basis_iff check_828faf43a59b_39 x
example : tests check_828faf43a59b_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第七条（节选）　任何单位和个人有权对损害城市市容和环境卫生的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_4a8c5ce4c918_7 : Rule := ⟨.right, none, some "任何单位和个人", "对损害城市市容和环境卫生的行为进行劝阻、投诉和举报"⟩
theorem rule_4a8c5ce4c918_7 (x : Request) :
    basis check_4a8c5ce4c918_7 x = .entitled ↔ established check_4a8c5ce4c918_7 x :=
  basis_iff check_4a8c5ce4c918_7 x
example : tests check_4a8c5ce4c918_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
