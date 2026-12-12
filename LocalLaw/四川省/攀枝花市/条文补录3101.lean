import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_9f0735402250_20 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_9f0735402250_20 (e : Evidence) (c : Claim) :
    review check_9f0735402250_20 e c = .supported ↔ supported check_9f0735402250_20 e c :=
  supported_iff check_9f0735402250_20 e c
example : tests check_9f0735402250_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9f0735402250_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9f0735402250_25 (e : Evidence) (c : Claim) :
    review check_9f0735402250_25 e c = .supported ↔ supported check_9f0735402250_25 e c :=
  supported_iff check_9f0735402250_25 e c
example : tests check_9f0735402250_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_9f0735402250_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_9f0735402250_27 (e : Evidence) (c : Claim) :
    review check_9f0735402250_27 e c = .supported ↔ supported check_9f0735402250_27 e c :=
  supported_iff check_9f0735402250_27 e c
example : tests check_9f0735402250_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十二条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_9f0735402250_32 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_9f0735402250_32 (e : Evidence) (c : Claim) :
    review check_9f0735402250_32 e c = .supported ↔ supported check_9f0735402250_32 e c :=
  supported_iff check_9f0735402250_32 e c
example : tests check_9f0735402250_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十三条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托高等院校、科研机构、行业协会等进行，
可选委托、授权及邀请
-/
def check_9f0735402250_53 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "高等院校、科研机构、行业协会等进行"⟩
theorem rule_9f0735402250_53 (e : Evidence) (c : Claim) :
    review check_9f0735402250_53 e c = .supported ↔ supported check_9f0735402250_53 e c :=
  supported_iff check_9f0735402250_53 e c
example : tests check_9f0735402250_53 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十八条（节选）　县（区）人民政府可以结合本地实际，延长本行政区域内的森林草原防火期和森林草原高火险期，
可选决策程序
-/
def check_c23d817f35af_18 : Rule := ⟨"县（区）人民政府", none, some "结合本地实际", .decision, "延长", "本行政区域内的森林草原防火期和森林草原高火险期"⟩
theorem rule_c23d817f35af_18 (e : Evidence) (c : Claim) :
    review check_c23d817f35af_18 e c = .supported ↔ supported check_c23d817f35af_18 e c :=
  supported_iff check_c23d817f35af_18 e c
example : tests check_c23d817f35af_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十五条（节选）　在森林高火险区或草原防火管制区内，市、县（区）人民政府必要时可以发布禁火令，
可选办理方式
-/
def check_c23d817f35af_25 : Rule := ⟨"在森林高火险区或草原防火管制区内，市、县（区）人民政府必要时", none, none, .method, "发布", "禁火令"⟩
theorem rule_c23d817f35af_25 (e : Evidence) (c : Claim) :
    review check_c23d817f35af_25 e c = .supported ↔ supported check_c23d817f35af_25 e c :=
  supported_iff check_c23d817f35af_25 e c
example : tests check_c23d817f35af_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十九条（节选）　森林草原防火期内，县（区）人民政府可以设置森林草原防火宣传劝导点，
可选组织及规划
-/
def check_c23d817f35af_29 : Rule := ⟨"森林草原防火期内，县（区）人民政府", none, none, .organization, "设置", "森林草原防火宣传劝导点"⟩
theorem rule_c23d817f35af_29 (e : Evidence) (c : Claim) :
    review check_c23d817f35af_29 e c = .supported ↔ supported check_c23d817f35af_29 e c :=
  supported_iff check_c23d817f35af_29 e c
example : tests check_c23d817f35af_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
