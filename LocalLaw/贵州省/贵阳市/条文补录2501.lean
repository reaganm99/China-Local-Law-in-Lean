import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十四条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复的，有关部门应当依法予以保护。
行动合法性核对
-/
def check_619a5241e8c3_14 : Rule := ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复的，有关部门", .lawful, "依法", "予以保护"⟩
theorem rule_619a5241e8c3_14 (e : Evidence) :
    review check_619a5241e8c3_14 e = .met ↔ fulfilled check_619a5241e8c3_14 e :=
  met_iff check_619a5241e8c3_14 e
example : tests check_619a5241e8c3_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第九条（节选）　中学、小学教育用地周边地区的规划建设，应当按照规划管理法律、法规的规定保留间距，
行动与明示依据核对
-/
def check_787828abf0e3_9 : Rule := ⟨"中学、小学教育用地周边地区的规划建设，", .reference, "按照规划管理法律、法规的规定", "保留间距"⟩
theorem rule_787828abf0e3_9 (e : Evidence) :
    review check_787828abf0e3_9 e = .met ↔ fulfilled check_787828abf0e3_9 e :=
  met_iff check_787828abf0e3_9 e
example : tests check_787828abf0e3_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十六条（节选）　建设用地使用年限届满，土地使用者需要继续使用土地的，应当依法申请续期。
行动合法性核对
-/
def check_6af9e89ced0c_16 : Rule := ⟨"建设用地使用年限届满，土地使用者需要继续使用土地的，", .lawful, "依法", "申请续期"⟩
theorem rule_6af9e89ced0c_16 (e : Evidence) :
    review check_6af9e89ced0c_16 e = .met ↔ fulfilled check_6af9e89ced0c_16 e :=
  met_iff check_6af9e89ced0c_16 e
example : tests check_6af9e89ced0c_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第七条（节选）　城市公共客运应当优先发展符合环保要求、运输效益较高的大容量车辆，
行动优先性核对
-/
def check_77ce5fab741e_7 : Rule := ⟨"城市公共客运", .priority, "优先", "发展符合环保要求、运输效益较高的大容量车辆"⟩
theorem rule_77ce5fab741e_7 (e : Evidence) :
    review check_77ce5fab741e_7 e = .met ↔ fulfilled check_77ce5fab741e_7 e :=
  met_iff check_77ce5fab741e_7 e
example : tests check_77ce5fab741e_7 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十七条（节选）　城市节水主管部门及其执法人员实施行政处罚，当事人履行行政处罚决定，必须严格遵守《中华人民共和国行政处罚法》的规定。
办理程度核对
-/
def check_09ed195d39de_27 : Rule := ⟨"城市节水主管部门及其执法人员实施行政处罚，当事人履行行政处罚决定，", .quality, "严格", "遵守《中华人民共和国行政处罚法》的规定"⟩
theorem rule_09ed195d39de_27 (e : Evidence) :
    review check_09ed195d39de_27 e = .met ↔ fulfilled check_09ed195d39de_27 e :=
  met_iff check_09ed195d39de_27 e
example : tests check_09ed195d39de_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十条（节选）　综合开发应当优先建设城市轨道交通运营配套设施，
行动优先性核对
-/
def check_eb030e4753ed_40 : Rule := ⟨"综合开发", .priority, "优先", "建设城市轨道交通运营配套设施"⟩
theorem rule_eb030e4753ed_40 (e : Evidence) :
    review check_eb030e4753ed_40 e = .met ↔ fulfilled check_eb030e4753ed_40 e :=
  met_iff check_eb030e4753ed_40 e
example : tests check_eb030e4753ed_40 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十四条（节选）　开发区、产业园区应当按照减量化、再利用、资源化的要求统筹规划、改造升级，
行动与明示依据核对
-/
def check_870b444ca203_14 : Rule := ⟨"开发区、产业园区", .reference, "按照减量化、再利用、资源化的要求", "统筹规划、改造升级"⟩
theorem rule_870b444ca203_14 (e : Evidence) :
    review check_870b444ca203_14 e = .met ↔ fulfilled check_870b444ca203_14 e :=
  met_iff check_870b444ca203_14 e
example : tests check_870b444ca203_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第五条（节选）　同一物业管理区域内，拥有两个以上业主的住宅、非住宅，应当统一设立维修资金，
办理程度核对
-/
def check_cc57744a5e67_5 : Rule := ⟨"同一物业管理区域内，拥有两个以上业主的住宅、非住宅，", .quality, "统一", "设立维修资金"⟩
theorem rule_cc57744a5e67_5 (e : Evidence) :
    review check_cc57744a5e67_5 e = .met ↔ fulfilled check_cc57744a5e67_5 e :=
  met_iff check_cc57744a5e67_5 e
example : tests check_cc57744a5e67_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第二十三条（节选）　经营殡葬设备、丧葬用品，应当依法办理营业执照，
行动合法性核对
-/
def check_db227fe0cec8_23 : Rule := ⟨"经营殡葬设备、丧葬用品，", .lawful, "依法", "办理营业执照"⟩
theorem rule_db227fe0cec8_23 (e : Evidence) :
    review check_db227fe0cec8_23 e = .met ↔ fulfilled check_db227fe0cec8_23 e :=
  met_iff check_db227fe0cec8_23 e
example : tests check_db227fe0cec8_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第七条（节选）　新建民用建筑的设计、建设、审查、施工、检测、监理、竣工验收和既有民用建筑节能改造等，应当严格执行民用建筑节能强制性标准，
办理程度核对
-/
def check_83ead596ad44_7 : Rule := ⟨"新建民用建筑的设计、建设、审查、施工、检测、监理、竣工验收和既有民用建筑节能改造等，", .quality, "严格", "执行民用建筑节能强制性标准"⟩
theorem rule_83ead596ad44_7 (e : Evidence) :
    review check_83ead596ad44_7 e = .met ↔ fulfilled check_83ead596ad44_7 e :=
  met_iff check_83ead596ad44_7 e
example : tests check_83ead596ad44_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十二条（节选）　环城林带范围内符合退耕还林的坡耕地，应当优先组织实施。
行动优先性核对
-/
def check_3fda07564dcd_12 : Rule := ⟨"环城林带范围内符合退耕还林的坡耕地，", .priority, "优先", "组织实施"⟩
theorem rule_3fda07564dcd_12 (e : Evidence) :
    review check_3fda07564dcd_12 e = .met ↔ fulfilled check_3fda07564dcd_12 e :=
  met_iff check_3fda07564dcd_12 e
example : tests check_3fda07564dcd_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十一条（节选）　街道办事处应当积极开展法治宣传，
办理程度核对
-/
def check_84d00649208b_21 : Rule := ⟨"街道办事处", .quality, "积极", "开展法治宣传"⟩
theorem rule_84d00649208b_21 (e : Evidence) :
    review check_84d00649208b_21 e = .met ↔ fulfilled check_84d00649208b_21 e :=
  met_iff check_84d00649208b_21 e
example : tests check_84d00649208b_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十四条（节选）　街道办事处在履行城市管理有关职责时，应当充分尊重辖区居民、企事业单位和其他社会组织的意愿，
办理程度核对
-/
def check_84d00649208b_24 : Rule := ⟨"街道办事处在履行城市管理有关职责时，", .quality, "充分", "尊重辖区居民、企事业单位和其他社会组织的意愿"⟩
theorem rule_84d00649208b_24 (e : Evidence) :
    review check_84d00649208b_24 e = .met ↔ fulfilled check_84d00649208b_24 e :=
  met_iff check_84d00649208b_24 e
example : tests check_84d00649208b_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十七条（节选）　业主大会、业主委员会和物业服务企业应当依法协助、配合街道办事处、居民委员会在其物业管理区域内开展社区建设与治理工作。
行动合法性核对
-/
def check_84d00649208b_37 : Rule := ⟨"业主大会、业主委员会和物业服务企业", .lawful, "依法", "协助、配合街道办事处、居民委员会在其物业管理区域内开展社区建设与治理工作"⟩
theorem rule_84d00649208b_37 (e : Evidence) :
    review check_84d00649208b_37 e = .met ↔ fulfilled check_84d00649208b_37 e :=
  met_iff check_84d00649208b_37 e
example : tests check_84d00649208b_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
