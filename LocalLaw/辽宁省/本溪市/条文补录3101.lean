import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d80fd827f5dc_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d80fd827f5dc_13 (e : Evidence) (c : Claim) :
    review check_d80fd827f5dc_13 e c = .supported ↔ supported check_d80fd827f5dc_13 e c :=
  supported_iff check_d80fd827f5dc_13 e c
example : tests check_d80fd827f5dc_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d80fd827f5dc_15 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d80fd827f5dc_15 (e : Evidence) (c : Claim) :
    review check_d80fd827f5dc_15 e c = .supported ↔ supported check_d80fd827f5dc_15 e c :=
  supported_iff check_d80fd827f5dc_15 e c
example : tests check_d80fd827f5dc_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第十九条（节选）　室内供热设施已经分户且保修期已满的热用户，可以申请临时停止供热。
可选申请及提议
-/
def check_d01c37a854c2_19 : Rule := ⟨"室内供热设施已经分户且保修期已满的热用户，", none, none, .request, "申请", "临时停止供热"⟩
theorem rule_d01c37a854c2_19 (e : Evidence) (c : Claim) :
    review check_d01c37a854c2_19 e c = .supported ↔ supported check_d01c37a854c2_19 e c :=
  supported_iff check_d01c37a854c2_19 e c
example : tests check_d01c37a854c2_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十九条（节选）　校车、大、中型客车可以按照规定使用公共交通专用车道。
可选办理方式
-/
def check_85417078c8b3_19 : Rule := ⟨"校车、大、中型客车", none, some "按照规定", .method, "使用", "公共交通专用车道"⟩
theorem rule_85417078c8b3_19 (e : Evidence) (c : Claim) :
    review check_85417078c8b3_19 e c = .supported ↔ supported check_85417078c8b3_19 e c :=
  supported_iff check_85417078c8b3_19 e c
example : tests check_85417078c8b3_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十五条（节选）　经市车辆停放行政主管部门批准，取得《本溪市经营性停车场许可证》的公共停车场可以提供有偿停放服务。
可选办理方式
-/
def check_e342a16ff523_15 : Rule := ⟨"经市车辆停放行政主管部门批准，取得《本溪市经营性停车场许可证》的公共停车场", some "经市车辆停放行政主管部门批准", none, .method, "提供", "有偿停放服务"⟩
theorem rule_e342a16ff523_15 (e : Evidence) (c : Claim) :
    review check_e342a16ff523_15 e c = .supported ↔ supported check_e342a16ff523_15 e c :=
  supported_iff check_e342a16ff523_15 e c
example : tests check_e342a16ff523_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十六条（节选）　需要编制城市规划的单位，可以委托具有相应资格的城市规划设计单位承担编制工作。
可选委托、授权及邀请
-/
def check_2665932de1b0_16 : Rule := ⟨"需要编制城市规划的单位，", none, none, .entrust, "委托", "具有相应资格的城市规划设计单位承担编制工作"⟩
theorem rule_2665932de1b0_16 (e : Evidence) (c : Claim) :
    review check_2665932de1b0_16 e c = .supported ↔ supported check_2665932de1b0_16 e c :=
  supported_iff check_2665932de1b0_16 e c
example : tests check_2665932de1b0_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十六条（节选）　承担文明行为促进工作职责的有关部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_757fea11c5aa_16 : Rule := ⟨"承担文明行为促进工作职责的有关部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_757fea11c5aa_16 (e : Evidence) (c : Claim) :
    review check_757fea11c5aa_16 e c = .supported ↔ supported check_757fea11c5aa_16 e c :=
  supported_iff check_757fea11c5aa_16 e c
example : tests check_757fea11c5aa_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十二条（节选）　从事手语翻译的残疾人工作专职人员，可以依照市人民政府相关规定，享受手语翻译特殊津贴。
可选办理方式
-/
def check_c08150552c65_22 : Rule := ⟨"从事手语翻译的残疾人工作专职人员，", none, some "依照市人民政府相关规定", .method, "享受", "手语翻译特殊津贴"⟩
theorem rule_c08150552c65_22 (e : Evidence) (c : Claim) :
    review check_c08150552c65_22 e c = .supported ↔ supported check_c08150552c65_22 e c :=
  supported_iff check_c08150552c65_22 e c
example : tests check_c08150552c65_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
