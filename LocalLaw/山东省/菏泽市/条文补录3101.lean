import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十三条（节选）　供用热双方对室内温度检测结果有异议，可以委托法定的鉴定机构进行检测，
可选委托、授权及邀请
-/
def check_bc7809cddabc_43 : Rule := ⟨"供用热双方对室内温度检测结果有异议，", none, none, .entrust, "委托", "法定的鉴定机构进行检测"⟩
theorem rule_bc7809cddabc_43 (e : Evidence) (c : Claim) :
    review check_bc7809cddabc_43 e c = .supported ↔ supported check_bc7809cddabc_43 e c :=
  supported_iff check_bc7809cddabc_43 e c
example : tests check_bc7809cddabc_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研和论证，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_fa0e2ee84748_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研和论证，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_fa0e2ee84748_19 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_19 e c = .supported ↔ supported check_fa0e2ee84748_19 e c :=
  supported_iff check_fa0e2ee84748_19 e c
example : tests check_fa0e2ee84748_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_fa0e2ee84748_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_fa0e2ee84748_26 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_26 e c = .supported ↔ supported check_fa0e2ee84748_26 e c :=
  supported_iff check_fa0e2ee84748_26 e c
example : tests check_fa0e2ee84748_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fa0e2ee84748_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_fa0e2ee84748_27 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_27 e c = .supported ↔ supported check_fa0e2ee84748_27 e c :=
  supported_iff check_fa0e2ee84748_27 e c
example : tests check_fa0e2ee84748_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议对地方性法规案中的主要问题进行讨论。
可选议事与提交程序
-/
def check_fa0e2ee84748_40 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议对地方性法规案中的主要问题进行讨论"⟩
theorem rule_fa0e2ee84748_40 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_40 e c = .supported ↔ supported check_fa0e2ee84748_40 e c :=
  supported_iff check_fa0e2ee84748_40 e c
example : tests check_fa0e2ee84748_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_fa0e2ee84748_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_fa0e2ee84748_47 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_47 e c = .supported ↔ supported check_fa0e2ee84748_47 e c :=
  supported_iff check_fa0e2ee84748_47 e c
example : tests check_fa0e2ee84748_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十四条（节选）　根据非物质文化遗产项目的特点和现状，可以采取抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护。
可选办理方式
-/
def check_051a3892848a_14 : Rule := ⟨"根据非物质文化遗产项目的特点和现状，", none, none, .method, "采取", "抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护"⟩
theorem rule_051a3892848a_14 (e : Evidence) (c : Claim) :
    review check_051a3892848a_14 e c = .supported ↔ supported check_051a3892848a_14 e c :=
  supported_iff check_051a3892848a_14 e c
example : tests check_051a3892848a_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
