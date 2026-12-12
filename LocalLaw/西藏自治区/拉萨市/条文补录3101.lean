import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第九条（节选）　依照法律规定的程序，可以提出对市人民代表大会常务委员会组成人员，
可选申请及提议
-/
def check_fc288d91b5cd_9 : Rule := ⟨"依照法律规定的程序，", none, none, .request, "提出", "对市人民代表大会常务委员会组成人员"⟩
theorem rule_fc288d91b5cd_9 (e : Evidence) (c : Claim) :
    review check_fc288d91b5cd_9 e c = .supported ↔ supported check_fc288d91b5cd_9 e c :=
  supported_iff check_fc288d91b5cd_9 e c
example : tests check_fc288d91b5cd_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十条（节选）　依照法律规定的程序，可以书面提出对市人民政府及其所属各工作部门、市中级人民法院、市人民检察院的质询案。
可选申请及提议
-/
def check_fc288d91b5cd_10 : Rule := ⟨"依照法律规定的程序，", none, some "书面", .request, "提出", "对市人民政府及其所属各工作部门、市中级人民法院、市人民检察院的质询案"⟩
theorem rule_fc288d91b5cd_10 (e : Evidence) (c : Claim) :
    review check_fc288d91b5cd_10 e c = .supported ↔ supported check_fc288d91b5cd_10 e c :=
  supported_iff check_fc288d91b5cd_10 e c
example : tests check_fc288d91b5cd_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十一条（节选）　依照法律规定的程序，可以提议组织关于特定问题的调查委员会，
可选申请及提议
-/
def check_fc288d91b5cd_11 : Rule := ⟨"依照法律规定的程序，", none, none, .request, "提议", "组织关于特定问题的调查委员会"⟩
theorem rule_fc288d91b5cd_11 (e : Evidence) (c : Claim) :
    review check_fc288d91b5cd_11 e c = .supported ↔ supported check_fc288d91b5cd_11 e c :=
  supported_iff check_fc288d91b5cd_11 e c
example : tests check_fc288d91b5cd_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十一条（节选）　常务委员会在举行会议时，根据会议议题，可以邀请有关代表列席会议。
可选委托、授权及邀请
-/
def check_fc288d91b5cd_51 : Rule := ⟨"常务委员会在举行会议时，根据会议议题，", none, none, .entrust, "邀请", "有关代表列席会议"⟩
theorem rule_fc288d91b5cd_51 (e : Evidence) (c : Claim) :
    review check_fc288d91b5cd_51 e c = .supported ↔ supported check_fc288d91b5cd_51 e c :=
  supported_iff check_fc288d91b5cd_51 e c
example : tests check_fc288d91b5cd_51 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十二条（节选）　根据工作需要可以邀请有关代表列席专门委员会会议，
可选委托、授权及邀请
-/
def check_fc288d91b5cd_52 : Rule := ⟨"根据工作需要", some "根据工作需要", none, .entrust, "邀请", "有关代表列席专门委员会会议"⟩
theorem rule_fc288d91b5cd_52 (e : Evidence) (c : Claim) :
    review check_fc288d91b5cd_52 e c = .supported ↔ supported check_fc288d91b5cd_52 e c :=
  supported_iff check_fc288d91b5cd_52 e c
example : tests check_fc288d91b5cd_52 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十一条（节选）　常务委员会主任会议认为必要时，可以邀请公民旁听常务委员会会议。
可选委托、授权及邀请
-/
def check_53f650789672_11 : Rule := ⟨"常务委员会主任会议认为必要时，", none, none, .entrust, "邀请", "公民旁听常务委员会会议"⟩
theorem rule_53f650789672_11 (e : Evidence) (c : Claim) :
    review check_53f650789672_11 e c = .supported ↔ supported check_53f650789672_11 e c :=
  supported_iff check_53f650789672_11 e c
example : tests check_53f650789672_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十条（节选）　常务委员会会议第一次审议地方性法规议案时，认为法规案在立法的必要性和可行性方面存在重大问题的，有关专门委员会或者常务委员会组成人员五人以上联名可以提出搁置审议的议案，
可选申请及提议
-/
def check_53f650789672_20 : Rule := ⟨"常务委员会会议第一次审议地方性法规议案时，认为法规案在立法的必要性和可行性方面存在重大问题的，有关专门委员会或者常务委员会组成人员五人以上联名", none, none, .request, "提出", "搁置审议的议案"⟩
theorem rule_53f650789672_20 (e : Evidence) (c : Claim) :
    review check_53f650789672_20 e c = .supported ↔ supported check_53f650789672_20 e c :=
  supported_iff check_53f650789672_20 e c
example : tests check_53f650789672_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十三条（节选）　提出质询案的过半数常务委员会组成人员对受质询机关的答复不满意时，经常务委员会主任会议决定，可以要求受质询机关再作答复。
可选申请及提议
-/
def check_53f650789672_33 : Rule := ⟨"提出质询案的过半数常务委员会组成人员对受质询机关的答复不满意时，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .request, "要求", "受质询机关再作答复"⟩
theorem rule_53f650789672_33 (e : Evidence) (c : Claim) :
    review check_53f650789672_33 e c = .supported ↔ supported check_53f650789672_33 e c :=
  supported_iff check_53f650789672_33 e c
example : tests check_53f650789672_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十五条（节选）　主席团第一次会议由市人民代表大会常务委员会主任召集，主任因故不能出席，可以委托副主任召集。
可选委托、授权及邀请
-/
def check_ebd26707a46a_15 : Rule := ⟨"主席团第一次会议由市人民代表大会常务委员会主任召集，主任因故不能出席，", none, none, .entrust, "委托", "副主任召集"⟩
theorem rule_ebd26707a46a_15 (e : Evidence) (c : Claim) :
    review check_ebd26707a46a_15 e c = .supported ↔ supported check_ebd26707a46a_15 e c :=
  supported_iff check_ebd26707a46a_15 e c
example : tests check_ebd26707a46a_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十条（节选）　调查工作完成后，由调查委员会向市人民代表大会提出调查报告，市人民代表大会根据调查委员会的报告，可以作出相应的决议。
可选决策程序
-/
def check_ebd26707a46a_50 : Rule := ⟨"调查工作完成后，由调查委员会向市人民代表大会提出调查报告，市人民代表大会根据调查委员会的报告，", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_ebd26707a46a_50 (e : Evidence) (c : Claim) :
    review check_ebd26707a46a_50 e c = .supported ↔ supported check_ebd26707a46a_50 e c :=
  supported_iff check_ebd26707a46a_50 e c
example : tests check_ebd26707a46a_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十九条（节选）　市人民政府设立市级犬只收容场所，县（区）人民政府可以根据实际需要设立犬只收容场所。
可选组织及规划
-/
def check_d62ee5de5ed7_29 : Rule := ⟨"市人民政府设立市级犬只收容场所，县（区）人民政府", none, some "根据实际需要", .organization, "设立", "犬只收容场所"⟩
theorem rule_d62ee5de5ed7_29 (e : Evidence) (c : Claim) :
    review check_d62ee5de5ed7_29 e c = .supported ↔ supported check_d62ee5de5ed7_29 e c :=
  supported_iff check_d62ee5de5ed7_29 e c
example : tests check_d62ee5de5ed7_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十四条（节选）　犬只收容场所可以根据实际情况开展犬只寄养服务。
可选组织及规划
-/
def check_d62ee5de5ed7_34 : Rule := ⟨"犬只收容场所", none, some "根据实际情况", .organization, "开展", "犬只寄养服务"⟩
theorem rule_d62ee5de5ed7_34 (e : Evidence) (c : Claim) :
    review check_d62ee5de5ed7_34 e c = .supported ↔ supported check_d62ee5de5ed7_34 e c :=
  supported_iff check_d62ee5de5ed7_34 e c
example : tests check_d62ee5de5ed7_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，市人民代表大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_44fe35306cd6_28 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，市人民代表大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_44fe35306cd6_28 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_28 e c = .supported ↔ supported check_44fe35306cd6_28 e c :=
  supported_iff check_44fe35306cd6_28 e c
example : tests check_44fe35306cd6_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经市人民代表大会主席团提出，由市人民代表大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_44fe35306cd6_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经市人民代表大会主席团提出，由市人民代表大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_44fe35306cd6_30 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_30 e c = .supported ↔ supported check_44fe35306cd6_30 e c :=
  supported_iff check_44fe35306cd6_30 e c
example : tests check_44fe35306cd6_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十七条（节选）　市人民代表大会常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_44fe35306cd6_37 : Rule := ⟨"市人民代表大会常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_44fe35306cd6_37 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_37 e c = .supported ↔ supported check_44fe35306cd6_37 e c :=
  supported_iff check_44fe35306cd6_37 e c
example : tests check_44fe35306cd6_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十九条（节选）　地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，市人民代表大会常务委员会主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决。
可选决策程序
-/
def check_44fe35306cd6_49 : Rule := ⟨"地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，市人民代表大会常务委员会主任会议根据市人民代表大会常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决"⟩
theorem rule_44fe35306cd6_49 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_49 e c = .supported ↔ supported check_44fe35306cd6_49 e c :=
  supported_iff check_44fe35306cd6_49 e c
example : tests check_44fe35306cd6_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经市人民代表大会常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_44fe35306cd6_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经市人民代表大会常务委员会主任会议决定，", some "经市人民代表大会常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_44fe35306cd6_50 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_50 e c = .supported ↔ supported check_44fe35306cd6_50 e c :=
  supported_iff check_44fe35306cd6_50 e c
example : tests check_44fe35306cd6_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十一条（节选）　主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，
可选决策程序
-/
def check_4ea976024e74_11 : Rule := ⟨"主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的时间、地点、路线"⟩
theorem rule_4ea976024e74_11 (e : Evidence) (c : Claim) :
    review check_4ea976024e74_11 e c = .supported ↔ supported check_4ea976024e74_11 e c :=
  supported_iff check_4ea976024e74_11 e c
example : tests check_4ea976024e74_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十六条（节选）　水利工程管理单位在确保水利工程安全、保证农田灌溉和防汛抗洪的前提下，可以依法开展多种经营，
可选组织及规划
-/
def check_f6f1d07f3e52_26 : Rule := ⟨"水利工程管理单位在确保水利工程安全、保证农田灌溉和防汛抗洪的前提下，", none, some "依法", .organization, "开展", "多种经营"⟩
theorem rule_f6f1d07f3e52_26 (e : Evidence) (c : Claim) :
    review check_f6f1d07f3e52_26 e c = .supported ↔ supported check_f6f1d07f3e52_26 e c :=
  supported_iff check_f6f1d07f3e52_26 e c
example : tests check_f6f1d07f3e52_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第二十四条（节选）　市、县（区）住房和城乡建设主管部门、街道办事处、乡镇人民政府、居民委员会、辖区派出所的代表必要时可以列席业主大会会议。
可选议事与提交程序
-/
def check_6ce3c5d2fad8_24 : Rule := ⟨"市、县（区）住房和城乡建设主管部门、街道办事处、乡镇人民政府、居民委员会、辖区派出所的代表必要时", none, none, .convene, "列席", "业主大会会议"⟩
theorem rule_6ce3c5d2fad8_24 (e : Evidence) (c : Claim) :
    review check_6ce3c5d2fad8_24 e c = .supported ↔ supported check_6ce3c5d2fad8_24 e c :=
  supported_iff check_6ce3c5d2fad8_24 e c
example : tests check_6ce3c5d2fad8_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十九条（节选）　机关、团体、企事业单位、学校、寺庙、农场、工矿区、工业园区等单位的绿化，可以采取见缝插绿、拆墙透绿等措施推进单位庭院绿化，
可选办理方式
-/
def check_e4e2300e5ea0_19 : Rule := ⟨"机关、团体、企事业单位、学校、寺庙、农场、工矿区、工业园区等单位的绿化，", none, none, .method, "采取", "见缝插绿、拆墙透绿等措施推进单位庭院绿化"⟩
theorem rule_e4e2300e5ea0_19 (e : Evidence) (c : Claim) :
    review check_e4e2300e5ea0_19 e c = .supported ↔ supported check_e4e2300e5ea0_19 e c :=
  supported_iff check_e4e2300e5ea0_19 e c
example : tests check_e4e2300e5ea0_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
