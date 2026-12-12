import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_bf0f55f0c6b3_9 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_bf0f55f0c6b3_9 (x : Request) :
    basis check_bf0f55f0c6b3_9 x = .allowed ↔ established check_bf0f55f0c6b3_9 x :=
  basis_iff check_bf0f55f0c6b3_9 x
example : tests check_bf0f55f0c6b3_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十六条（节选）　常务委员会可以聘请相关领域专家、专业人员等为立法工作提供咨询和支持。
主体许可行为
-/
def check_bf0f55f0c6b3_66 : Rule := ⟨.may, none, some "常务委员会", "聘请相关领域专家、专业人员等为立法工作提供咨询和支持"⟩
theorem rule_bf0f55f0c6b3_66 (x : Request) :
    basis check_bf0f55f0c6b3_66 x = .allowed ↔ established check_bf0f55f0c6b3_66 x :=
  basis_iff check_bf0f55f0c6b3_66 x
example : tests check_bf0f55f0c6b3_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十条（节选）　列入告知承诺制目录的，申请人可以自主选择是否采用告知承诺制办理。
条件许可行为
-/
def check_493a3e7989c6_30 : Rule := ⟨.may, some "列入告知承诺制目录的", some "申请人", "自主选择是否采用告知承诺制办理"⟩
theorem rule_493a3e7989c6_30 (x : Request) :
    basis check_493a3e7989c6_30 x = .allowed ↔ established check_493a3e7989c6_30 x :=
  basis_iff check_493a3e7989c6_30 x
example : tests check_493a3e7989c6_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十六条（节选）　公民、法人、其他组织认为地方性法规、政府规章、规范性文件存在违反国家优化营商环境决策部署、违反法律法规规定或者明显不适当情形的，有权依法提出书面审查建议。
条件权利行使
-/
def check_493a3e7989c6_36 : Rule := ⟨.right, some "公民、法人、其他组织认为地方性法规、政府规章、规范性文件存在违反国家优化营商环境决策部署、违反法律法规规定或者明显不适当情形的", none, "依法提出书面审查建议"⟩
theorem rule_493a3e7989c6_36 (x : Request) :
    basis check_493a3e7989c6_36 x = .entitled ↔ established check_493a3e7989c6_36 x :=
  basis_iff check_493a3e7989c6_36 x
example : tests check_493a3e7989c6_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二十八条（节选）　不听劝阻或者制止无效的，可以拒绝提供服务或者劝离。
条件许可行为
-/
def check_75944c281c74_28 : Rule := ⟨.may, some "不听劝阻或者制止无效的", none, "拒绝提供服务或者劝离"⟩
theorem rule_75944c281c74_28 (x : Request) :
    basis check_75944c281c74_28 x = .allowed ↔ established check_75944c281c74_28 x :=
  basis_iff check_75944c281c74_28 x
example : tests check_75944c281c74_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
