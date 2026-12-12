import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十四条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草、调研、座谈、论证、听证等工作，
行动时效性核对
-/
def check_4fb05441b184_54 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草、调研、座谈、论证、听证等工作"⟩
theorem rule_4fb05441b184_54 (e : Evidence) :
    review check_4fb05441b184_54 e = .met ↔ fulfilled check_4fb05441b184_54 e :=
  met_iff check_4fb05441b184_54 e
example : tests check_4fb05441b184_54 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第六条（节选）　市发展和改革、财政、国有资产监督管理、自然资源、生态环境、交通运输、水务、应急管理、工业和信息化等有关部门，应当按照各自职责做好管廊的相关监督管理工作。
行动与明示依据核对
-/
def check_34e5a026d9a4_6 : Rule := ⟨"市发展和改革、财政、国有资产监督管理、自然资源、生态环境、交通运输、水务、应急管理、工业和信息化等有关部门，", .reference, "按照各自职责", "做好管廊的相关监督管理工作"⟩
theorem rule_34e5a026d9a4_6 (e : Evidence) :
    review check_34e5a026d9a4_6 e = .met ↔ fulfilled check_34e5a026d9a4_6 e :=
  met_iff check_34e5a026d9a4_6 e
example : tests check_34e5a026d9a4_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第八条（节选）　承担城市道路养护、维修的单位应当严格执行城市道路养护、维修的技术规范，
办理程度核对
-/
def check_5263dfcf94ea_8 : Rule := ⟨"承担城市道路养护、维修的单位", .quality, "严格", "执行城市道路养护、维修的技术规范"⟩
theorem rule_5263dfcf94ea_8 (e : Evidence) :
    review check_5263dfcf94ea_8 e = .met ↔ fulfilled check_5263dfcf94ea_8 e :=
  met_iff check_5263dfcf94ea_8 e
example : tests check_5263dfcf94ea_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第九条（节选）　设计单位、施工单位、监理单位及其注册执业人员应当按照民用建筑节能强制性标准进行设计、施工、监理。
行动与明示依据核对
-/
def check_fcff33f0bec0_9 : Rule := ⟨"设计单位、施工单位、监理单位及其注册执业人员", .reference, "按照民用建筑节能强制性标准", "进行设计、施工、监理"⟩
theorem rule_fcff33f0bec0_9 (e : Evidence) :
    review check_fcff33f0bec0_9 e = .met ↔ fulfilled check_fcff33f0bec0_9 e :=
  met_iff check_fcff33f0bec0_9 e
example : tests check_fcff33f0bec0_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十九条（节选）　市人民政府应当积极推进供热体制改革，
办理程度核对
-/
def check_fcff33f0bec0_29 : Rule := ⟨"市人民政府", .quality, "积极", "推进供热体制改革"⟩
theorem rule_fcff33f0bec0_29 (e : Evidence) :
    review check_fcff33f0bec0_29 e = .met ↔ fulfilled check_fcff33f0bec0_29 e :=
  met_iff check_fcff33f0bec0_29 e
example : tests check_fcff33f0bec0_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第三十条（节选）　机关办公建筑和大型公共建筑应当充分利用自然采光，
办理程度核对
-/
def check_fcff33f0bec0_30 : Rule := ⟨"机关办公建筑和大型公共建筑", .quality, "充分", "利用自然采光"⟩
theorem rule_fcff33f0bec0_30 (e : Evidence) :
    review check_fcff33f0bec0_30 e = .met ↔ fulfilled check_fcff33f0bec0_30 e :=
  met_iff check_fcff33f0bec0_30 e
example : tests check_fcff33f0bec0_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十七条（节选）　户外广告设施设置发生倒塌、脱落、坠落，造成人身和财产损害的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_b8a3b682fcd5_27 : Rule := ⟨"户外广告设施设置发生倒塌、脱落、坠落，造成人身和财产损害的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_b8a3b682fcd5_27 (e : Evidence) :
    review check_b8a3b682fcd5_27 e = .met ↔ fulfilled check_b8a3b682fcd5_27 e :=
  met_iff check_b8a3b682fcd5_27 e
example : tests check_b8a3b682fcd5_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十八条（节选）　道路临时停车泊位的设置应当严格实行总量控制。
办理程度核对
-/
def check_3d742c8d7643_28 : Rule := ⟨"道路临时停车泊位的设置", .quality, "严格", "实行总量控制"⟩
theorem rule_3d742c8d7643_28 (e : Evidence) :
    review check_3d742c8d7643_28 e = .met ↔ fulfilled check_3d742c8d7643_28 e :=
  met_iff check_3d742c8d7643_28 e
example : tests check_3d742c8d7643_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第三十六条（节选）　学校（幼儿园）和校外培训机构应当按照规定落实相关防控措施，
行动与明示依据核对
-/
def check_69ddfbab9c65_36 : Rule := ⟨"学校（幼儿园）和校外培训机构", .reference, "按照规定", "落实相关防控措施"⟩
theorem rule_69ddfbab9c65_36 (e : Evidence) :
    review check_69ddfbab9c65_36 e = .met ↔ fulfilled check_69ddfbab9c65_36 e :=
  met_iff check_69ddfbab9c65_36 e
example : tests check_69ddfbab9c65_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十五条（节选）　市自然资源主管部门在出让、划拨土地时，涉及城市轨道交通线路安全保护区的，应当提前征求市住房和城乡建设主管部门、交通运输主管部门意见。
行动时效性核对
-/
def check_5c8ff840c3c6_15 : Rule := ⟨"市自然资源主管部门在出让、划拨土地时，涉及城市轨道交通线路安全保护区的，", .timing, "提前", "征求市住房和城乡建设主管部门、交通运输主管部门意见"⟩
theorem rule_5c8ff840c3c6_15 (e : Evidence) :
    review check_5c8ff840c3c6_15 e = .met ↔ fulfilled check_5c8ff840c3c6_15 e :=
  met_iff check_5c8ff840c3c6_15 e
example : tests check_5c8ff840c3c6_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十一条（节选）　开发区管委会应当依法对投资建设项目的产业政策、规划选址、规划条件、环境评价、安全评价、用地标准等内容进行审核。
行动合法性核对
-/
def check_e5b16929f94c_11 : Rule := ⟨"开发区管委会", .lawful, "依法", "对投资建设项目的产业政策、规划选址、规划条件、环境评价、安全评价、用地标准等内容进行审核"⟩
theorem rule_e5b16929f94c_11 (e : Evidence) :
    review check_e5b16929f94c_11 e = .met ↔ fulfilled check_e5b16929f94c_11 e :=
  met_iff check_e5b16929f94c_11 e
example : tests check_e5b16929f94c_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
