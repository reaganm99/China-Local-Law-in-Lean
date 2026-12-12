import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_314279e63fed_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_314279e63fed_12 (e : Evidence) (c : Claim) :
    review check_314279e63fed_12 e c = .supported ↔ supported check_314279e63fed_12 e c :=
  supported_iff check_314279e63fed_12 e c
example : tests check_314279e63fed_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_314279e63fed_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_314279e63fed_14 (e : Evidence) (c : Claim) :
    review check_314279e63fed_14 e c = .supported ↔ supported check_314279e63fed_14 e c :=
  supported_iff check_314279e63fed_14 e c
example : tests check_314279e63fed_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十四条（节选）　长期由家庭成员居家照护的失能老年人，其家庭成员可以请求民政部门安排失能老年人临时入住养老机构，
可选申请及提议
-/
def check_9fdd23174186_24 : Rule := ⟨"长期由家庭成员居家照护的失能老年人，其家庭成员", none, none, .request, "请求", "民政部门安排失能老年人临时入住养老机构"⟩
theorem rule_9fdd23174186_24 (e : Evidence) (c : Claim) :
    review check_9fdd23174186_24 e c = .supported ↔ supported check_9fdd23174186_24 e c :=
  supported_iff check_9fdd23174186_24 e c
example : tests check_9fdd23174186_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十七条（节选）　城市更新中建筑退让、建筑间距、建筑密度、日照标准、绿地率、机动车停车位等相关指标，确有实施困难无法达到现行标准和规范的，在满足消防等安全要求并征得相关权利人同意后，可以按照不低于原建造时的标准进行审批。
可选办理方式
-/
def check_3c89a3d34a41_17 : Rule := ⟨"城市更新中建筑退让、建筑间距、建筑密度、日照标准、绿地率、机动车停车位等相关指标，确有实施困难无法达到现行标准和规范的，在满足消防等安全要求并征得相关权利人同意后，", none, some "按照不低于原建造时的标准", .method, "进行", "审批"⟩
theorem rule_3c89a3d34a41_17 (e : Evidence) (c : Claim) :
    review check_3c89a3d34a41_17 e c = .supported ↔ supported check_3c89a3d34a41_17 e c :=
  supported_iff check_3c89a3d34a41_17 e c
example : tests check_3c89a3d34a41_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十六条（节选）　根据非物质文化遗产项目的特点和现状，可以采取抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护。
可选办理方式
-/
def check_db93bfc20414_16 : Rule := ⟨"根据非物质文化遗产项目的特点和现状，", none, none, .method, "采取", "抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护"⟩
theorem rule_db93bfc20414_16 (e : Evidence) (c : Claim) :
    review check_db93bfc20414_16 e c = .supported ↔ supported check_db93bfc20414_16 e c :=
  supported_iff check_db93bfc20414_16 e c
example : tests check_db93bfc20414_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
