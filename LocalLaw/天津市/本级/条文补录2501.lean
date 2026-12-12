import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十三条（节选）　自贸试验区应当依法履行行政监督管理职责，
行动合法性核对
-/
def check_fa197034e485_13 : Rule := ⟨"自贸试验区", .lawful, "依法", "履行行政监督管理职责"⟩
theorem rule_fa197034e485_13 (e : Evidence) :
    review check_fa197034e485_13 e = .met ↔ fulfilled check_fa197034e485_13 e :=
  met_iff check_fa197034e485_13 e
example : tests check_fa197034e485_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十三条（节选）　对垄断协议、滥用市场支配地位以及滥用行政权力排除、限制竞争等行为，相关执法机构应当依法开展调查。
行动合法性核对
-/
def check_fa197034e485_63 : Rule := ⟨"对垄断协议、滥用市场支配地位以及滥用行政权力排除、限制竞争等行为，相关执法机构", .lawful, "依法", "开展调查"⟩
theorem rule_fa197034e485_63 (e : Evidence) :
    review check_fa197034e485_63 e = .met ↔ fulfilled check_fa197034e485_63 e :=
  met_iff check_fa197034e485_63 e
example : tests check_fa197034e485_63 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十五条（节选）　办理不动产登记，申请人应当按照规定交纳登记费和证书工本费。
行动与明示依据核对
-/
def check_33d26e8efb13_25 : Rule := ⟨"办理不动产登记，申请人", .reference, "按照规定", "交纳登记费和证书工本费"⟩
theorem rule_33d26e8efb13_25 (e : Evidence) :
    review check_33d26e8efb13_25 e = .met ↔ fulfilled check_33d26e8efb13_25 e :=
  met_iff check_33d26e8efb13_25 e
example : tests check_33d26e8efb13_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十三条（节选）　政府财政资金安排、设立的风险投资资金和风险投资机构，应当优先支持专利技术产业化项目的投融资需求。
行动优先性核对
-/
def check_2e1a026705c4_33 : Rule := ⟨"政府财政资金安排、设立的风险投资资金和风险投资机构，", .priority, "优先", "支持专利技术产业化项目的投融资需求"⟩
theorem rule_2e1a026705c4_33 (e : Evidence) :
    review check_2e1a026705c4_33 e = .met ↔ fulfilled check_2e1a026705c4_33 e :=
  met_iff check_2e1a026705c4_33 e
example : tests check_2e1a026705c4_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十六条（节选）　各级人民政府义务植树主管部门和各单位应当积极开展义务植树宣传教育，
办理程度核对
-/
def check_89eb8488d368_16 : Rule := ⟨"各级人民政府义务植树主管部门和各单位", .quality, "积极", "开展义务植树宣传教育"⟩
theorem rule_89eb8488d368_16 (e : Evidence) :
    review check_89eb8488d368_16 e = .met ↔ fulfilled check_89eb8488d368_16 e :=
  met_iff check_89eb8488d368_16 e
example : tests check_89eb8488d368_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十二条（节选）　市和相关区人民政府应当严格实行土地用途管制，
办理程度核对
-/
def check_a8975c7c9aa4_12 : Rule := ⟨"市和相关区人民政府", .quality, "严格", "实行土地用途管制"⟩
theorem rule_a8975c7c9aa4_12 (e : Evidence) :
    review check_a8975c7c9aa4_12 e = .met ↔ fulfilled check_a8975c7c9aa4_12 e :=
  met_iff check_a8975c7c9aa4_12 e
example : tests check_a8975c7c9aa4_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十七条（节选）　重新答复代表时，承办单位应当认真研究代表不满意的内容及理由，
办理程度核对
-/
def check_6d1388a5ca37_27 : Rule := ⟨"重新答复代表时，承办单位", .quality, "认真", "研究代表不满意的内容及理由"⟩
theorem rule_6d1388a5ca37_27 (e : Evidence) :
    review check_6d1388a5ca37_27 e = .met ↔ fulfilled check_6d1388a5ca37_27 e :=
  met_iff check_6d1388a5ca37_27 e
example : tests check_6d1388a5ca37_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第十条（节选）　市人大常委会法制工作机构对各方面提出的意见，应当认真研究并积极予以吸收采纳，
办理程度核对
-/
def check_732543c7aafd_10 : Rule := ⟨"市人大常委会法制工作机构对各方面提出的意见，", .quality, "认真", "研究并积极予以吸收采纳"⟩
theorem rule_732543c7aafd_10 (e : Evidence) :
    review check_732543c7aafd_10 e = .met ↔ fulfilled check_732543c7aafd_10 e :=
  met_iff check_732543c7aafd_10 e
example : tests check_732543c7aafd_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十六条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_afc2181346ad_26 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_afc2181346ad_26 (e : Evidence) :
    review check_afc2181346ad_26 e = .met ↔ fulfilled check_afc2181346ad_26 e :=
  met_iff check_afc2181346ad_26 e
example : tests check_afc2181346ad_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第三条（节选）　企业应当依法实行平等协商、集体合同、职工董事、职工监事和企务公开等制度。
行动合法性核对
-/
def check_4b0d181c5d4e_3 : Rule := ⟨"企业", .lawful, "依法", "实行平等协商、集体合同、职工董事、职工监事和企务公开等制度"⟩
theorem rule_4b0d181c5d4e_3 (e : Evidence) :
    review check_4b0d181c5d4e_3 e = .met ↔ fulfilled check_4b0d181c5d4e_3 e :=
  met_iff check_4b0d181c5d4e_3 e
example : tests check_4b0d181c5d4e_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第四条（节选）　职工应当依法行使参与企业民主管理权利，
行动合法性核对
-/
def check_4b0d181c5d4e_4 : Rule := ⟨"职工", .lawful, "依法", "行使参与企业民主管理权利"⟩
theorem rule_4b0d181c5d4e_4 (e : Evidence) :
    review check_4b0d181c5d4e_4 e = .met ↔ fulfilled check_4b0d181c5d4e_4 e :=
  met_iff check_4b0d181c5d4e_4 e
example : tests check_4b0d181c5d4e_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第五条（节选）　企业工会应当依法组织职工参与企业民主管理，
行动合法性核对
-/
def check_4b0d181c5d4e_5 : Rule := ⟨"企业工会", .lawful, "依法", "组织职工参与企业民主管理"⟩
theorem rule_4b0d181c5d4e_5 (e : Evidence) :
    review check_4b0d181c5d4e_5 e = .met ↔ fulfilled check_4b0d181c5d4e_5 e :=
  met_iff check_4b0d181c5d4e_5 e
example : tests check_4b0d181c5d4e_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第六条（节选）　市和区、县人民政府及其有关部门应当按照各自职责支持职工参与企业民主管理，
行动与明示依据核对
-/
def check_4b0d181c5d4e_6 : Rule := ⟨"市和区、县人民政府及其有关部门", .reference, "按照各自职责", "支持职工参与企业民主管理"⟩
theorem rule_4b0d181c5d4e_6 (e : Evidence) :
    review check_4b0d181c5d4e_6 e = .met ↔ fulfilled check_4b0d181c5d4e_6 e :=
  met_iff check_4b0d181c5d4e_6 e
example : tests check_4b0d181c5d4e_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十七条（节选）　职工董事、职工监事应当依法履行职责，
行动合法性核对
-/
def check_4b0d181c5d4e_17 : Rule := ⟨"职工董事、职工监事", .lawful, "依法", "履行职责"⟩
theorem rule_4b0d181c5d4e_17 (e : Evidence) :
    review check_4b0d181c5d4e_17 e = .met ↔ fulfilled check_4b0d181c5d4e_17 e :=
  met_iff check_4b0d181c5d4e_17 e
example : tests check_4b0d181c5d4e_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十条（节选）　市住房公积金管理中心应当依法接受市审计部门的审计监督。
行动合法性核对
-/
def check_545467a8a381_40 : Rule := ⟨"市住房公积金管理中心", .lawful, "依法", "接受市审计部门的审计监督"⟩
theorem rule_545467a8a381_40 (e : Evidence) :
    review check_545467a8a381_40 e = .met ↔ fulfilled check_545467a8a381_40 e :=
  met_iff check_545467a8a381_40 e
example : tests check_545467a8a381_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第八条（节选）　编制供热专项规划，应当优先发展热电联产和利用清洁能源、可再生能源供热。
行动优先性核对
-/
def check_0ce0f903c0b2_8 : Rule := ⟨"编制供热专项规划，", .priority, "优先", "发展热电联产和利用清洁能源、可再生能源供热"⟩
theorem rule_0ce0f903c0b2_8 (e : Evidence) :
    review check_0ce0f903c0b2_8 e = .met ↔ fulfilled check_0ce0f903c0b2_8 e :=
  met_iff check_0ce0f903c0b2_8 e
example : tests check_0ce0f903c0b2_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十六条（节选）　新建房屋供热配套和既有房屋供热补建，应当按照有关规定交纳供热工程建设费。
行动与明示依据核对
-/
def check_0ce0f903c0b2_16 : Rule := ⟨"新建房屋供热配套和既有房屋供热补建，", .reference, "按照有关规定", "交纳供热工程建设费"⟩
theorem rule_0ce0f903c0b2_16 (e : Evidence) :
    review check_0ce0f903c0b2_16 e = .met ↔ fulfilled check_0ce0f903c0b2_16 e :=
  met_iff check_0ce0f903c0b2_16 e
example : tests check_0ce0f903c0b2_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十七条（节选）　供热单位与用热户应当依法签订供用热合同。
行动合法性核对
-/
def check_0ce0f903c0b2_17 : Rule := ⟨"供热单位与用热户", .lawful, "依法", "签订供用热合同"⟩
theorem rule_0ce0f903c0b2_17 (e : Evidence) :
    review check_0ce0f903c0b2_17 e = .met ↔ fulfilled check_0ce0f903c0b2_17 e :=
  met_iff check_0ce0f903c0b2_17 e
example : tests check_0ce0f903c0b2_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四十二条（节选）　市和区人民政府应当依法保障大数据项目建设用地；
行动合法性核对
-/
def check_2523c83fab3b_42 : Rule := ⟨"市和区人民政府", .lawful, "依法", "保障大数据项目建设用地"⟩
theorem rule_2523c83fab3b_42 (e : Evidence) :
    review check_2523c83fab3b_42 e = .met ↔ fulfilled check_2523c83fab3b_42 e :=
  met_iff check_2523c83fab3b_42 e
example : tests check_2523c83fab3b_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十四条（节选）　有关部门和单位应当积极组织开展各类智能制造供需对接活动，
办理程度核对
-/
def check_e318fffd971c_34 : Rule := ⟨"有关部门和单位", .quality, "积极", "组织开展各类智能制造供需对接活动"⟩
theorem rule_e318fffd971c_34 (e : Evidence) :
    review check_e318fffd971c_34 e = .met ↔ fulfilled check_e318fffd971c_34 e :=
  met_iff check_e318fffd971c_34 e
example : tests check_e318fffd971c_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十一条（节选）　智能网联汽车创新应用活动主体应当依法履行安全生产主体责任，
行动合法性核对
-/
def check_2deb94a4c7e5_31 : Rule := ⟨"智能网联汽车创新应用活动主体", .lawful, "依法", "履行安全生产主体责任"⟩
theorem rule_2deb94a4c7e5_31 (e : Evidence) :
    review check_2deb94a4c7e5_31 e = .met ↔ fulfilled check_2deb94a4c7e5_31 e :=
  met_iff check_2deb94a4c7e5_31 e
example : tests check_2deb94a4c7e5_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第四十条（节选）　智能网联汽车在开展创新应用活动中对地理信息数据进行采集、存储、传输和处理的行为，属于《中华人民共和国测绘法》规定的测绘活动，应当依照测绘相关法律法规进行规范和管理。
行动与明示依据核对
-/
def check_2deb94a4c7e5_40 : Rule := ⟨"智能网联汽车在开展创新应用活动中对地理信息数据进行采集、存储、传输和处理的行为，属于《中华人民共和国测绘法》规定的测绘活动，", .reference, "依照测绘相关法律法规", "进行规范和管理"⟩
theorem rule_2deb94a4c7e5_40 (e : Evidence) :
    review check_2deb94a4c7e5_40 e = .met ↔ fulfilled check_2deb94a4c7e5_40 e :=
  met_iff check_2deb94a4c7e5_40 e
example : tests check_2deb94a4c7e5_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第九条（节选）　国家机关应当依法履行职责，
行动合法性核对
-/
def check_11b3d906f18f_9 : Rule := ⟨"国家机关", .lawful, "依法", "履行职责"⟩
theorem rule_11b3d906f18f_9 (e : Evidence) :
    review check_11b3d906f18f_9 e = .met ↔ fulfilled check_11b3d906f18f_9 e :=
  met_iff check_11b3d906f18f_9 e
example : tests check_11b3d906f18f_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十九条（节选）　建设公共体育场地设施，应当充分考虑未成年人、老年人和残疾人等群体的特殊需求，
办理程度核对
-/
def check_ccea61a72eec_29 : Rule := ⟨"建设公共体育场地设施，", .quality, "充分", "考虑未成年人、老年人和残疾人等群体的特殊需求"⟩
theorem rule_ccea61a72eec_29 (e : Evidence) :
    review check_ccea61a72eec_29 e = .met ↔ fulfilled check_ccea61a72eec_29 e :=
  met_iff check_ccea61a72eec_29 e
example : tests check_ccea61a72eec_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十一条（节选）　收费公路服务区应当按照国家有关标准统筹规划、合理布局，
行动与明示依据核对
-/
def check_14204e7dde11_41 : Rule := ⟨"收费公路服务区", .reference, "按照国家有关标准", "统筹规划、合理布局"⟩
theorem rule_14204e7dde11_41 (e : Evidence) :
    review check_14204e7dde11_41 e = .met ↔ fulfilled check_14204e7dde11_41 e :=
  met_iff check_14204e7dde11_41 e
example : tests check_14204e7dde11_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第七条（节选）　设立农民专业合作社应当依法制定章程，
行动合法性核对
-/
def check_d0155772349b_7 : Rule := ⟨"设立农民专业合作社", .lawful, "依法", "制定章程"⟩
theorem rule_d0155772349b_7 (e : Evidence) :
    review check_d0155772349b_7 e = .met ↔ fulfilled check_d0155772349b_7 e :=
  met_iff check_d0155772349b_7 e
example : tests check_d0155772349b_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十条（节选）　农民专业合作社涉及农产品加工、仓储、办公所需的非农建设用地，在符合土地利用总体规划和城乡总体规划的基础上，国土资源管理部门应当优先安排用地计划，
行动优先性核对
-/
def check_d0155772349b_30 : Rule := ⟨"农民专业合作社涉及农产品加工、仓储、办公所需的非农建设用地，在符合土地利用总体规划和城乡总体规划的基础上，国土资源管理部门", .priority, "优先", "安排用地计划"⟩
theorem rule_d0155772349b_30 (e : Evidence) :
    review check_d0155772349b_30 e = .met ↔ fulfilled check_d0155772349b_30 e :=
  met_iff check_d0155772349b_30 e
example : tests check_d0155772349b_30 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十七条（节选）　人大街道工委承担区人大常委会安排和交办的工作，应当根据要求制定工作方案，
行动与明示依据核对
-/
def check_ce5d489fbbe3_17 : Rule := ⟨"人大街道工委承担区人大常委会安排和交办的工作，", .reference, "根据要求", "制定工作方案"⟩
theorem rule_ce5d489fbbe3_17 (e : Evidence) :
    review check_ce5d489fbbe3_17 e = .met ↔ fulfilled check_ce5d489fbbe3_17 e :=
  met_iff check_ce5d489fbbe3_17 e
example : tests check_ce5d489fbbe3_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第八条（节选）　医院举办者应当依法保障医院安全秩序管理工作所需的必要条件，
行动合法性核对
-/
def check_2fec6f709158_8 : Rule := ⟨"医院举办者", .lawful, "依法", "保障医院安全秩序管理工作所需的必要条件"⟩
theorem rule_2fec6f709158_8 (e : Evidence) :
    review check_2fec6f709158_8 e = .met ↔ fulfilled check_2fec6f709158_8 e :=
  met_iff check_2fec6f709158_8 e
example : tests check_2fec6f709158_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第七条（节选）　选举委员会应当依法做好华侨选民登记工作。
行动合法性核对
-/
def check_afcb3a1cbe7d_7 : Rule := ⟨"选举委员会", .lawful, "依法", "做好华侨选民登记工作"⟩
theorem rule_afcb3a1cbe7d_7 (e : Evidence) :
    review check_afcb3a1cbe7d_7 e = .met ↔ fulfilled check_afcb3a1cbe7d_7 e :=
  met_iff check_afcb3a1cbe7d_7 e
example : tests check_afcb3a1cbe7d_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十九条（节选）　华侨在本市就业的，用人单位和华侨应当按照国家和本市有关规定缴存、提取和使用住房公积金，
行动与明示依据核对
-/
def check_afcb3a1cbe7d_19 : Rule := ⟨"华侨在本市就业的，用人单位和华侨", .reference, "按照国家和本市有关规定", "缴存、提取和使用住房公积金"⟩
theorem rule_afcb3a1cbe7d_19 (e : Evidence) :
    review check_afcb3a1cbe7d_19 e = .met ↔ fulfilled check_afcb3a1cbe7d_19 e :=
  met_iff check_afcb3a1cbe7d_19 e
example : tests check_afcb3a1cbe7d_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三十三条（节选）　行政、事业单位使用历史风貌建筑办公的，按照历史风貌建筑和历史风貌建筑区保护规划需要腾迁的，应当逐步进行腾迁。
办理程度核对
-/
def check_69180cb24895_33 : Rule := ⟨"行政、事业单位使用历史风貌建筑办公的，按照历史风貌建筑和历史风貌建筑区保护规划需要腾迁的，", .quality, "逐步", "进行腾迁"⟩
theorem rule_69180cb24895_33 (e : Evidence) :
    review check_69180cb24895_33 e = .met ↔ fulfilled check_69180cb24895_33 e :=
  met_iff check_69180cb24895_33 e
example : tests check_69180cb24895_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十一条（节选）　机关、群团组织、企业事业单位应当严格落实有关规定，
办理程度核对
-/
def check_6a6e1f1f0643_11 : Rule := ⟨"机关、群团组织、企业事业单位", .quality, "严格", "落实有关规定"⟩
theorem rule_6a6e1f1f0643_11 (e : Evidence) :
    review check_6a6e1f1f0643_11 e = .met ↔ fulfilled check_6a6e1f1f0643_11 e :=
  met_iff check_6a6e1f1f0643_11 e
example : tests check_6a6e1f1f0643_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十二条（节选）　广告经营者、广告发布者应当依法查验有关证明文件，
行动合法性核对
-/
def check_9e9379235293_32 : Rule := ⟨"广告经营者、广告发布者", .lawful, "依法", "查验有关证明文件"⟩
theorem rule_9e9379235293_32 (e : Evidence) :
    review check_9e9379235293_32 e = .met ↔ fulfilled check_9e9379235293_32 e :=
  met_iff check_9e9379235293_32 e
example : tests check_9e9379235293_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三十五条（节选）　建设占用土地，涉及农用地转为建设用地的，应当依法办理农用地转用审批手续；
行动合法性核对
-/
def check_a4b35057b5bb_35 : Rule := ⟨"建设占用土地，涉及农用地转为建设用地的，", .lawful, "依法", "办理农用地转用审批手续"⟩
theorem rule_a4b35057b5bb_35 (e : Evidence) :
    review check_a4b35057b5bb_35 e = .met ↔ fulfilled check_a4b35057b5bb_35 e :=
  met_iff check_a4b35057b5bb_35 e
example : tests check_a4b35057b5bb_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十六条（节选）　各类涉及土地开发利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_3edf90c2581f_16 : Rule := ⟨"各类涉及土地开发利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_3edf90c2581f_16 (e : Evidence) :
    review check_3edf90c2581f_16 e = .met ↔ fulfilled check_3edf90c2581f_16 e :=
  met_iff check_3edf90c2581f_16 e
example : tests check_3edf90c2581f_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十一条（节选）　编制立法规划、拟订立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_2f5eb3d9452c_51 : Rule := ⟨"编制立法规划、拟订立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_2f5eb3d9452c_51 (e : Evidence) :
    review check_2f5eb3d9452c_51 e = .met ↔ fulfilled check_2f5eb3d9452c_51 e :=
  met_iff check_2f5eb3d9452c_51 e
example : tests check_2f5eb3d9452c_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_2f5eb3d9452c_53 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_2f5eb3d9452c_53 (e : Evidence) :
    review check_2f5eb3d9452c_53 e = .met ↔ fulfilled check_2f5eb3d9452c_53 e :=
  met_iff check_2f5eb3d9452c_53 e
example : tests check_2f5eb3d9452c_53 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第二十一条（节选）　地方金融组织由于解散、被依法宣告破产等原因终止的，应当依法组织清算，
行动合法性核对
-/
def check_c6df7d35eabf_21 : Rule := ⟨"地方金融组织由于解散、被依法宣告破产等原因终止的，", .lawful, "依法", "组织清算"⟩
theorem rule_c6df7d35eabf_21 (e : Evidence) :
    review check_c6df7d35eabf_21 e = .met ↔ fulfilled check_c6df7d35eabf_21 e :=
  met_iff check_c6df7d35eabf_21 e
example : tests check_c6df7d35eabf_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十一条（节选）　城市更新项目应当依法确定实施主体。
行动合法性核对
-/
def check_b8083ba54a43_21 : Rule := ⟨"城市更新项目", .lawful, "依法", "确定实施主体"⟩
theorem rule_b8083ba54a43_21 (e : Evidence) :
    review check_b8083ba54a43_21 e = .met ↔ fulfilled check_b8083ba54a43_21 e :=
  met_iff check_b8083ba54a43_21 e
example : tests check_b8083ba54a43_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十七条（节选）　城市更新项目建设完成后应当依法组织竣工验收。
行动合法性核对
-/
def check_b8083ba54a43_27 : Rule := ⟨"城市更新项目建设完成后", .lawful, "依法", "组织竣工验收"⟩
theorem rule_b8083ba54a43_27 (e : Evidence) :
    review check_b8083ba54a43_27 e = .met ↔ fulfilled check_b8083ba54a43_27 e :=
  met_iff check_b8083ba54a43_27 e
example : tests check_b8083ba54a43_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十条（节选）　城市道路的设计和施工，必须严格执行国家和本市有关城市道路设计、施工的技术规范、标准和规程。
办理程度核对
-/
def check_8bb03f697d33_10 : Rule := ⟨"城市道路的设计和施工，", .quality, "严格", "执行国家和本市有关城市道路设计、施工的技术规范、标准和规程"⟩
theorem rule_8bb03f697d33_10 (e : Evidence) :
    review check_8bb03f697d33_10 e = .met ↔ fulfilled check_8bb03f697d33_10 e :=
  met_iff check_8bb03f697d33_10 e
example : tests check_8bb03f697d33_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第二十条（节选）　在有条件的区域，应当逐步推进初期雨水收集与处理，
办理程度核对
-/
def check_4973dc53ebc4_20 : Rule := ⟨"在有条件的区域，", .quality, "逐步", "推进初期雨水收集与处理"⟩
theorem rule_4973dc53ebc4_20 (e : Evidence) :
    review check_4973dc53ebc4_20 e = .met ↔ fulfilled check_4973dc53ebc4_20 e :=
  met_iff check_4973dc53ebc4_20 e
example : tests check_4973dc53ebc4_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十条（节选）　医疗保障经办机构、医疗保险费征收机构、定点医药机构以及其他相关部门和单位，应当妥善保管与基本医疗保险基金收支相关的登记、申报、支付结算等档案和凭证。
办理程度核对
-/
def check_83ad3ddb4c04_40 : Rule := ⟨"医疗保障经办机构、医疗保险费征收机构、定点医药机构以及其他相关部门和单位，", .quality, "妥善", "保管与基本医疗保险基金收支相关的登记、申报、支付结算等档案和凭证"⟩
theorem rule_83ad3ddb4c04_40 (e : Evidence) :
    review check_83ad3ddb4c04_40 e = .met ↔ fulfilled check_83ad3ddb4c04_40 e :=
  met_iff check_83ad3ddb4c04_40 e
example : tests check_83ad3ddb4c04_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十五条（节选）　在道路、广场、公园和其他公共场所进行清扫保洁作业，应当严格执行清扫保洁作业有关标准，
办理程度核对
-/
def check_9a0d228dba15_65 : Rule := ⟨"在道路、广场、公园和其他公共场所进行清扫保洁作业，", .quality, "严格", "执行清扫保洁作业有关标准"⟩
theorem rule_9a0d228dba15_65 (e : Evidence) :
    review check_9a0d228dba15_65 e = .met ↔ fulfilled check_9a0d228dba15_65 e :=
  met_iff check_9a0d228dba15_65 e
example : tests check_9a0d228dba15_65 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第二十条（节选）　发生自然灾害、火灾、人身伤害等突发事件时，幼儿园应当优先保护在园幼儿的安全。
行动优先性核对
-/
def check_14e681cbdce0_20 : Rule := ⟨"发生自然灾害、火灾、人身伤害等突发事件时，幼儿园", .priority, "优先", "保护在园幼儿的安全"⟩
theorem rule_14e681cbdce0_20 (e : Evidence) :
    review check_14e681cbdce0_20 e = .met ↔ fulfilled check_14e681cbdce0_20 e :=
  met_iff check_14e681cbdce0_20 e
example : tests check_14e681cbdce0_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第二十三条（节选）　幼儿园应当按照幼儿园教职工配备标准配备保育教育人员。
行动与明示依据核对
-/
def check_14e681cbdce0_23 : Rule := ⟨"幼儿园", .reference, "按照幼儿园教职工配备标准", "配备保育教育人员"⟩
theorem rule_14e681cbdce0_23 (e : Evidence) :
    review check_14e681cbdce0_23 e = .met ↔ fulfilled check_14e681cbdce0_23 e :=
  met_iff check_14e681cbdce0_23 e
example : tests check_14e681cbdce0_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第五条（节选）　学校举办者应当依法保障学校安全工作所需费用和其他必要条件，
行动合法性核对
-/
def check_3812ede41d41_5 : Rule := ⟨"学校举办者", .lawful, "依法", "保障学校安全工作所需费用和其他必要条件"⟩
theorem rule_3812ede41d41_5 (e : Evidence) :
    review check_3812ede41d41_5 e = .met ↔ fulfilled check_3812ede41d41_5 e :=
  met_iff check_3812ede41d41_5 e
example : tests check_3812ede41d41_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十五条（节选）　宗教活动场所经批准筹备后，应当依法办理建设项目相关手续，
行动合法性核对
-/
def check_8b3b780d39d7_15 : Rule := ⟨"宗教活动场所经批准筹备后，", .lawful, "依法", "办理建设项目相关手续"⟩
theorem rule_8b3b780d39d7_15 (e : Evidence) :
    review check_8b3b780d39d7_15 e = .met ↔ fulfilled check_8b3b780d39d7_15 e :=
  met_iff check_8b3b780d39d7_15 e
example : tests check_8b3b780d39d7_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十四条（节选）　活动举办地的区人民政府有关部门以及乡镇人民政府、街道办事处，应当依据各自职责实施必要的管理，
行动与明示依据核对
-/
def check_8b3b780d39d7_34 : Rule := ⟨"活动举办地的区人民政府有关部门以及乡镇人民政府、街道办事处，", .reference, "依据各自职责", "实施必要的管理"⟩
theorem rule_8b3b780d39d7_34 (e : Evidence) :
    review check_8b3b780d39d7_34 e = .met ↔ fulfilled check_8b3b780d39d7_34 e :=
  met_iff check_8b3b780d39d7_34 e
example : tests check_8b3b780d39d7_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第六条（节选）　市和区应当按照规定推进产业工人队伍建设改革，
行动与明示依据核对
-/
def check_e3ecc4fc9aeb_6 : Rule := ⟨"市和区", .reference, "按照规定", "推进产业工人队伍建设改革"⟩
theorem rule_e3ecc4fc9aeb_6 (e : Evidence) :
    review check_e3ecc4fc9aeb_6 e = .met ↔ fulfilled check_e3ecc4fc9aeb_6 e :=
  met_iff check_e3ecc4fc9aeb_6 e
example : tests check_e3ecc4fc9aeb_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十条（节选）　人力资源和社会保障、交通运输、市场监督管理、邮政、网信等部门应当按照职责推动平台企业、平台用工合作企业建立健全集体协商机制，
行动与明示依据核对
-/
def check_e3ecc4fc9aeb_20 : Rule := ⟨"人力资源和社会保障、交通运输、市场监督管理、邮政、网信等部门", .reference, "按照职责", "推动平台企业、平台用工合作企业建立健全集体协商机制"⟩
theorem rule_e3ecc4fc9aeb_20 (e : Evidence) :
    review check_e3ecc4fc9aeb_20 e = .met ↔ fulfilled check_e3ecc4fc9aeb_20 e :=
  met_iff check_e3ecc4fc9aeb_20 e
example : tests check_e3ecc4fc9aeb_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十三条（节选）　市场监督管理部门应当主动提供市场主体登记档案在线查询服务，
办理程度核对
-/
def check_7ca75783b055_13 : Rule := ⟨"市场监督管理部门", .quality, "主动", "提供市场主体登记档案在线查询服务"⟩
theorem rule_7ca75783b055_13 (e : Evidence) :
    review check_7ca75783b055_13 e = .met ↔ fulfilled check_7ca75783b055_13 e :=
  met_iff check_7ca75783b055_13 e
example : tests check_7ca75783b055_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五条（节选）　有关部门和单位应当按照各自职责落实平安建设工作责任。
行动与明示依据核对
-/
def check_28bde0b0a6f8_5 : Rule := ⟨"有关部门和单位", .reference, "按照各自职责", "落实平安建设工作责任"⟩
theorem rule_28bde0b0a6f8_5 (e : Evidence) :
    review check_28bde0b0a6f8_5 e = .met ↔ fulfilled check_28bde0b0a6f8_5 e :=
  met_iff check_28bde0b0a6f8_5 e
example : tests check_28bde0b0a6f8_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十二条（节选）　司法行政部门应当依法推进社区矫正工作，
行动合法性核对
-/
def check_28bde0b0a6f8_32 : Rule := ⟨"司法行政部门", .lawful, "依法", "推进社区矫正工作"⟩
theorem rule_28bde0b0a6f8_32 (e : Evidence) :
    review check_28bde0b0a6f8_32 e = .met ↔ fulfilled check_28bde0b0a6f8_32 e :=
  met_iff check_28bde0b0a6f8_32 e
example : tests check_28bde0b0a6f8_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三条（节选）　市和区发展改革、规划和自然资源、城市管理、财政、统计等部门和公共机构节能工作主管部门应当按照职责分工做好相关工作。
行动与明示依据核对
-/
def check_733c1a1fa6bb_3 : Rule := ⟨"市和区发展改革、规划和自然资源、城市管理、财政、统计等部门和公共机构节能工作主管部门", .reference, "按照职责分工", "做好相关工作"⟩
theorem rule_733c1a1fa6bb_3 (e : Evidence) :
    review check_733c1a1fa6bb_3 e = .met ↔ fulfilled check_733c1a1fa6bb_3 e :=
  met_iff check_733c1a1fa6bb_3 e
example : tests check_733c1a1fa6bb_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十六条（节选）　设计单位应当按照建筑节能标准进行设计，
行动与明示依据核对
-/
def check_733c1a1fa6bb_16 : Rule := ⟨"设计单位", .reference, "按照建筑节能标准", "进行设计"⟩
theorem rule_733c1a1fa6bb_16 (e : Evidence) :
    review check_733c1a1fa6bb_16 e = .met ↔ fulfilled check_733c1a1fa6bb_16 e :=
  met_iff check_733c1a1fa6bb_16 e
example : tests check_733c1a1fa6bb_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十七条（节选）　施工图审查机构应当按照民用建筑节能强制性标准对施工图设计文件进行审查，
行动与明示依据核对
-/
def check_733c1a1fa6bb_17 : Rule := ⟨"施工图审查机构", .reference, "按照民用建筑节能强制性标准", "对施工图设计文件进行审查"⟩
theorem rule_733c1a1fa6bb_17 (e : Evidence) :
    review check_733c1a1fa6bb_17 e = .met ↔ fulfilled check_733c1a1fa6bb_17 e :=
  met_iff check_733c1a1fa6bb_17 e
example : tests check_733c1a1fa6bb_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十七条（节选）　绿色建筑建设项目的规划设计方案，应当按照本市绿色建筑的相关标准进行编制和审查。
行动与明示依据核对
-/
def check_733c1a1fa6bb_27 : Rule := ⟨"绿色建筑建设项目的规划设计方案，", .reference, "按照本市绿色建筑的相关标准", "进行编制和审查"⟩
theorem rule_733c1a1fa6bb_27 (e : Evidence) :
    review check_733c1a1fa6bb_27 e = .met ↔ fulfilled check_733c1a1fa6bb_27 e :=
  met_iff check_733c1a1fa6bb_27 e
example : tests check_733c1a1fa6bb_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四条（节选）　建设工程的建设、勘察、设计、施工和工程监理单位，应当严格履行质量义务，
办理程度核对
-/
def check_300eb0c46c61_4 : Rule := ⟨"建设工程的建设、勘察、设计、施工和工程监理单位，", .quality, "严格", "履行质量义务"⟩
theorem rule_300eb0c46c61_4 (e : Evidence) :
    review check_300eb0c46c61_4 e = .met ↔ fulfilled check_300eb0c46c61_4 e :=
  met_iff check_300eb0c46c61_4 e
example : tests check_300eb0c46c61_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二条（节选）　本市行政区域内机关、群团组织、企业事业单位、社会组织、其他组织和公民，应当依法履行拥军优属的职责和义务。
行动合法性核对
-/
def check_aa359b6e4a3e_2 : Rule := ⟨"本市行政区域内机关、群团组织、企业事业单位、社会组织、其他组织和公民，", .lawful, "依法", "履行拥军优属的职责和义务"⟩
theorem rule_aa359b6e4a3e_2 (e : Evidence) :
    review check_aa359b6e4a3e_2 e = .met ↔ fulfilled check_aa359b6e4a3e_2 e :=
  met_iff check_aa359b6e4a3e_2 e
example : tests check_aa359b6e4a3e_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十八条（节选）　市级政府投资项目竣工验收合格后形成的固定资产，项目单位应当依法办理产权登记。
行动合法性核对
-/
def check_b1a2fea0e82d_38 : Rule := ⟨"市级政府投资项目竣工验收合格后形成的固定资产，项目单位", .lawful, "依法", "办理产权登记"⟩
theorem rule_b1a2fea0e82d_38 (e : Evidence) :
    review check_b1a2fea0e82d_38 e = .met ↔ fulfilled check_b1a2fea0e82d_38 e :=
  met_iff check_b1a2fea0e82d_38 e
example : tests check_b1a2fea0e82d_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十七条（节选）　市级政府投资项目应当严格执行预算绩效管理制度，
办理程度核对
-/
def check_b1a2fea0e82d_47 : Rule := ⟨"市级政府投资项目", .quality, "严格", "执行预算绩效管理制度"⟩
theorem rule_b1a2fea0e82d_47 (e : Evidence) :
    review check_b1a2fea0e82d_47 e = .met ↔ fulfilled check_b1a2fea0e82d_47 e :=
  met_iff check_b1a2fea0e82d_47 e
example : tests check_b1a2fea0e82d_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十三条（节选）　博物馆、图书馆和其他文物收藏单位应当充分发挥馆藏文物的作用，
办理程度核对
-/
def check_1168d93fa383_23 : Rule := ⟨"博物馆、图书馆和其他文物收藏单位", .quality, "充分", "发挥馆藏文物的作用"⟩
theorem rule_1168d93fa383_23 (e : Evidence) :
    review check_1168d93fa383_23 e = .met ↔ fulfilled check_1168d93fa383_23 e :=
  met_iff check_1168d93fa383_23 e
example : tests check_1168d93fa383_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十五条（节选）　旅游经营者应当严格执行安全生产管理和消防安全管理的法律、法规和国家标准、行业标准，
办理程度核对
-/
def check_5945dc7423fb_45 : Rule := ⟨"旅游经营者", .quality, "严格", "执行安全生产管理和消防安全管理的法律、法规和国家标准、行业标准"⟩
theorem rule_5945dc7423fb_45 (e : Evidence) :
    review check_5945dc7423fb_45 e = .met ↔ fulfilled check_5945dc7423fb_45 e :=
  met_iff check_5945dc7423fb_45 e
example : tests check_5945dc7423fb_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十四条（节选）　市和区人民政府及其有关部门在科技规划计划制定、实施方案论证、指南编制、政策调研中，应当充分听取民营经济组织的意见建议，
办理程度核对
-/
def check_faf73ea8e947_34 : Rule := ⟨"市和区人民政府及其有关部门在科技规划计划制定、实施方案论证、指南编制、政策调研中，", .quality, "充分", "听取民营经济组织的意见建议"⟩
theorem rule_faf73ea8e947_34 (e : Evidence) :
    review check_faf73ea8e947_34 e = .met ↔ fulfilled check_faf73ea8e947_34 e :=
  met_iff check_faf73ea8e947_34 e
example : tests check_faf73ea8e947_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十九条（节选）　在相关标准制定过程中，应当充分征求民营经济组织及其经营者的意见建议，
办理程度核对
-/
def check_faf73ea8e947_39 : Rule := ⟨"在相关标准制定过程中，", .quality, "充分", "征求民营经济组织及其经营者的意见建议"⟩
theorem rule_faf73ea8e947_39 (e : Evidence) :
    review check_faf73ea8e947_39 e = .met ↔ fulfilled check_faf73ea8e947_39 e :=
  met_iff check_faf73ea8e947_39 e
example : tests check_faf73ea8e947_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第十一条（节选）　市和区气象主管机构所属气象台站应当按照职责承担相应的气候资源探测任务。
行动与明示依据核对
-/
def check_b1d0296d60e2_11 : Rule := ⟨"市和区气象主管机构所属气象台站", .reference, "按照职责", "承担相应的气候资源探测任务"⟩
theorem rule_b1d0296d60e2_11 (e : Evidence) :
    review check_b1d0296d60e2_11 e = .met ↔ fulfilled check_b1d0296d60e2_11 e :=
  met_iff check_b1d0296d60e2_11 e
example : tests check_b1d0296d60e2_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十九条（节选）　市和有关区水行政主管部门应当按照权限组织、协调、实施、监督本行政区域内水量调度工作，
行动与明示依据核对
-/
def check_1565e1b7abde_29 : Rule := ⟨"市和有关区水行政主管部门", .reference, "按照权限", "组织、协调、实施、监督本行政区域内水量调度工作"⟩
theorem rule_1565e1b7abde_29 (e : Evidence) :
    review check_1565e1b7abde_29 e = .met ↔ fulfilled check_1565e1b7abde_29 e :=
  met_iff check_1565e1b7abde_29 e
example : tests check_1565e1b7abde_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十六条（节选）　对于永定河流域水环境质量不达标的区，市生态环境部门应当依法实施更加严格的水污染物排放总量管控措施。
行动合法性核对
-/
def check_1565e1b7abde_36 : Rule := ⟨"对于永定河流域水环境质量不达标的区，市生态环境部门", .lawful, "依法", "实施更加严格的水污染物排放总量管控措施"⟩
theorem rule_1565e1b7abde_36 (e : Evidence) :
    review check_1565e1b7abde_36 e = .met ↔ fulfilled check_1565e1b7abde_36 e :=
  met_iff check_1565e1b7abde_36 e
example : tests check_1565e1b7abde_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十七条（节选）　提供测绘成果应当依法签订协议，
行动合法性核对
-/
def check_fdd73ddfb5d6_27 : Rule := ⟨"提供测绘成果", .lawful, "依法", "签订协议"⟩
theorem rule_fdd73ddfb5d6_27 (e : Evidence) :
    review check_fdd73ddfb5d6_27 e = .met ↔ fulfilled check_fdd73ddfb5d6_27 e :=
  met_iff check_fdd73ddfb5d6_27 e
example : tests check_fdd73ddfb5d6_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十四条（节选）　本市海域使用审批权限以外的项目用海，应当按照国家有关规定履行报批程序。
行动与明示依据核对
-/
def check_8d1b01266d62_14 : Rule := ⟨"本市海域使用审批权限以外的项目用海，", .reference, "按照国家有关规定", "履行报批程序"⟩
theorem rule_8d1b01266d62_14 (e : Evidence) :
    review check_8d1b01266d62_14 e = .met ↔ fulfilled check_8d1b01266d62_14 e :=
  met_iff check_8d1b01266d62_14 e
example : tests check_8d1b01266d62_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十三条（节选）　水务部门、城市管理部门应当按照职责分工加强对城市湿地的管理和保护，
行动与明示依据核对
-/
def check_39ebd596ca3b_33 : Rule := ⟨"水务部门、城市管理部门", .reference, "按照职责分工", "加强对城市湿地的管理和保护"⟩
theorem rule_39ebd596ca3b_33 (e : Evidence) :
    review check_39ebd596ca3b_33 e = .met ↔ fulfilled check_39ebd596ca3b_33 e :=
  met_iff check_39ebd596ca3b_33 e
example : tests check_39ebd596ca3b_33 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十六条（节选）　市和区人民政府组织开展湿地保护与修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_39ebd596ca3b_36 : Rule := ⟨"市和区人民政府组织开展湿地保护与修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_39ebd596ca3b_36 (e : Evidence) :
    review check_39ebd596ca3b_36 e = .met ↔ fulfilled check_39ebd596ca3b_36 e :=
  met_iff check_39ebd596ca3b_36 e
example : tests check_39ebd596ca3b_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第六条（节选）　各成员单位应当按照职责分工做好爱国卫生工作。
行动与明示依据核对
-/
def check_cdf1fbc5e57d_6 : Rule := ⟨"各成员单位", .reference, "按照职责分工", "做好爱国卫生工作"⟩
theorem rule_cdf1fbc5e57d_6 (e : Evidence) :
    review check_cdf1fbc5e57d_6 e = .met ↔ fulfilled check_cdf1fbc5e57d_6 e :=
  met_iff check_cdf1fbc5e57d_6 e
example : tests check_cdf1fbc5e57d_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十三条（节选）　有两个以上业主的新建住宅和非住宅物业，应当按照规定交纳专项维修资金。
行动与明示依据核对
-/
def check_d020bc3e5b24_53 : Rule := ⟨"有两个以上业主的新建住宅和非住宅物业，", .reference, "按照规定", "交纳专项维修资金"⟩
theorem rule_d020bc3e5b24_53 (e : Evidence) :
    review check_d020bc3e5b24_53 e = .met ↔ fulfilled check_d020bc3e5b24_53 e :=
  met_iff check_d020bc3e5b24_53 e
example : tests check_d020bc3e5b24_53 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第三条（节选）　公民、法人和其他组织应当积极参与献血活动。
办理程度核对
-/
def check_56e5d664e1ad_3 : Rule := ⟨"公民、法人和其他组织", .quality, "积极", "参与献血活动"⟩
theorem rule_56e5d664e1ad_3 (e : Evidence) :
    review check_56e5d664e1ad_3 e = .met ↔ fulfilled check_56e5d664e1ad_3 e :=
  met_iff check_56e5d664e1ad_3 e
example : tests check_56e5d664e1ad_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第五条（节选）　公众应当积极参加生态文明教育活动。
办理程度核对
-/
def check_23eba352c589_5 : Rule := ⟨"公众", .quality, "积极", "参加生态文明教育活动"⟩
theorem rule_23eba352c589_5 (e : Evidence) :
    review check_23eba352c589_5 e = .met ↔ fulfilled check_23eba352c589_5 e :=
  met_iff check_23eba352c589_5 e
example : tests check_23eba352c589_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十一条（节选）　民商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构等仲裁机构应当依法开展矛盾纠纷化解工作，
行动合法性核对
-/
def check_2aa8d306f41a_41 : Rule := ⟨"民商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构等仲裁机构", .lawful, "依法", "开展矛盾纠纷化解工作"⟩
theorem rule_2aa8d306f41a_41 (e : Evidence) :
    review check_2aa8d306f41a_41 e = .met ↔ fulfilled check_2aa8d306f41a_41 e :=
  met_iff check_2aa8d306f41a_41 e
example : tests check_2aa8d306f41a_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十八条（节选）　发展改革部门、生态环境部门和其他部门应当按照各自职责加强对碳排放情况的监督检查，
行动与明示依据核对
-/
def check_c4127df071bb_18 : Rule := ⟨"发展改革部门、生态环境部门和其他部门", .reference, "按照各自职责", "加强对碳排放情况的监督检查"⟩
theorem rule_c4127df071bb_18 (e : Evidence) :
    review check_c4127df071bb_18 e = .met ↔ fulfilled check_c4127df071bb_18 e :=
  met_iff check_c4127df071bb_18 e
example : tests check_c4127df071bb_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十条（节选）　机关、事业单位、国有企业以及使用财政资金的其他组织应当严格执行国家有关空调室内温度控制的规定，
办理程度核对
-/
def check_c4127df071bb_40 : Rule := ⟨"机关、事业单位、国有企业以及使用财政资金的其他组织", .quality, "严格", "执行国家有关空调室内温度控制的规定"⟩
theorem rule_c4127df071bb_40 (e : Evidence) :
    review check_c4127df071bb_40 e = .met ↔ fulfilled check_c4127df071bb_40 e :=
  met_iff check_c4127df071bb_40 e
example : tests check_c4127df071bb_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第八条（节选）　从事粮食生产、收购、储存、运输、加工、销售等活动的粮食生产经营者，应当严格遵守有关法律、法规、规章的规定，
办理程度核对
-/
def check_23a30bbbffe6_8 : Rule := ⟨"从事粮食生产、收购、储存、运输、加工、销售等活动的粮食生产经营者，", .quality, "严格", "遵守有关法律、法规、规章的规定"⟩
theorem rule_23a30bbbffe6_8 (e : Evidence) :
    review check_23a30bbbffe6_8 e = .met ↔ fulfilled check_23a30bbbffe6_8 e :=
  met_iff check_23a30bbbffe6_8 e
example : tests check_23a30bbbffe6_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第六十二条（节选）　交通运输、发展改革、粮食和储备、邮政管理等部门应当按照职责优化粮食物流运输组织，
行动与明示依据核对
-/
def check_23a30bbbffe6_62 : Rule := ⟨"交通运输、发展改革、粮食和储备、邮政管理等部门", .reference, "按照职责", "优化粮食物流运输组织"⟩
theorem rule_23a30bbbffe6_62 (e : Evidence) :
    review check_23a30bbbffe6_62 e = .met ↔ fulfilled check_23a30bbbffe6_62 e :=
  met_iff check_23a30bbbffe6_62 e
example : tests check_23a30bbbffe6_62 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第六十三条（节选）　粮食和储备、农业农村、工业和信息化等部门应当按照职责引导粮食经营者应用粮食适度加工技术，
行动与明示依据核对
-/
def check_23a30bbbffe6_63 : Rule := ⟨"粮食和储备、农业农村、工业和信息化等部门", .reference, "按照职责", "引导粮食经营者应用粮食适度加工技术"⟩
theorem rule_23a30bbbffe6_63 (e : Evidence) :
    review check_23a30bbbffe6_63 e = .met ↔ fulfilled check_23a30bbbffe6_63 e :=
  met_iff check_23a30bbbffe6_63 e
example : tests check_23a30bbbffe6_63 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十八条（节选）　七里海、八仙山、蓟县中上元古界、盘山、北大港、官港、大黄堡、团泊、宝坻青龙湾等自然保护区，应当依照法律法规保护其自然环境和生态系统，
行动与明示依据核对
-/
def check_99faa2112e8c_28 : Rule := ⟨"七里海、八仙山、蓟县中上元古界、盘山、北大港、官港、大黄堡、团泊、宝坻青龙湾等自然保护区，", .reference, "依照法律法规", "保护其自然环境和生态系统"⟩
theorem rule_99faa2112e8c_28 (e : Evidence) :
    review check_99faa2112e8c_28 e = .met ↔ fulfilled check_99faa2112e8c_28 e :=
  met_iff check_99faa2112e8c_28 e
example : tests check_99faa2112e8c_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十四条（节选）　城市管理主管部门、林业行政主管部门应当依法履行绿化工作监督管理职责，
行动合法性核对
-/
def check_99faa2112e8c_54 : Rule := ⟨"城市管理主管部门、林业行政主管部门", .lawful, "依法", "履行绿化工作监督管理职责"⟩
theorem rule_99faa2112e8c_54 (e : Evidence) :
    review check_99faa2112e8c_54 e = .met ↔ fulfilled check_99faa2112e8c_54 e :=
  met_iff check_99faa2112e8c_54 e
example : tests check_99faa2112e8c_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十条（节选）　绿色生态屏障二级管控区内各类工业园区应当严格落实国家和本市有关产业政策，
办理程度核对
-/
def check_61ba3e15cbbf_10 : Rule := ⟨"绿色生态屏障二级管控区内各类工业园区", .quality, "严格", "落实国家和本市有关产业政策"⟩
theorem rule_61ba3e15cbbf_10 (e : Evidence) :
    review check_61ba3e15cbbf_10 e = .met ↔ fulfilled check_61ba3e15cbbf_10 e :=
  met_iff check_61ba3e15cbbf_10 e
example : tests check_61ba3e15cbbf_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十八条（节选）　生成式人工智能服务提供者应当依法承担网络信息内容生产者责任，
行动合法性核对
-/
def check_b60a6dd5fd31_28 : Rule := ⟨"生成式人工智能服务提供者", .lawful, "依法", "承担网络信息内容生产者责任"⟩
theorem rule_b60a6dd5fd31_28 (e : Evidence) :
    review check_b60a6dd5fd31_28 e = .met ↔ fulfilled check_b60a6dd5fd31_28 e :=
  met_iff check_b60a6dd5fd31_28 e
example : tests check_b60a6dd5fd31_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十六条（节选）　市和区人民政府及其有关部门应当积极推进信息资源整合、共享和开放，
办理程度核对
-/
def check_b60a6dd5fd31_36 : Rule := ⟨"市和区人民政府及其有关部门", .quality, "积极", "推进信息资源整合、共享和开放"⟩
theorem rule_b60a6dd5fd31_36 (e : Evidence) :
    review check_b60a6dd5fd31_36 e = .met ↔ fulfilled check_b60a6dd5fd31_36 e :=
  met_iff check_b60a6dd5fd31_36 e
example : tests check_b60a6dd5fd31_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第三条（节选）　本市应当积极发展老年人教育事业。
办理程度核对
-/
def check_6c21e014ad3a_3 : Rule := ⟨"本市", .quality, "积极", "发展老年人教育事业"⟩
theorem rule_6c21e014ad3a_3 (e : Evidence) :
    review check_6c21e014ad3a_3 e = .met ↔ fulfilled check_6c21e014ad3a_3 e :=
  met_iff check_6c21e014ad3a_3 e
example : tests check_6c21e014ad3a_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十三条（节选）　对开展职业农民培训的职业学校和职业培训机构，市和区人力资源和社会保障部门应当按照规定给予培训补贴。
行动与明示依据核对
-/
def check_8b2b9d4ca953_53 : Rule := ⟨"对开展职业农民培训的职业学校和职业培训机构，市和区人力资源和社会保障部门", .reference, "按照规定", "给予培训补贴"⟩
theorem rule_8b2b9d4ca953_53 (e : Evidence) :
    review check_8b2b9d4ca953_53 e = .met ↔ fulfilled check_8b2b9d4ca953_53 e :=
  met_iff check_8b2b9d4ca953_53 e
example : tests check_8b2b9d4ca953_53 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十四条（节选）　市和区人民政府应当优先将符合条件的职业教育项目纳入地方政府专项债券、预算内投资等支持范围。
行动优先性核对
-/
def check_8b2b9d4ca953_54 : Rule := ⟨"市和区人民政府", .priority, "优先", "将符合条件的职业教育项目纳入地方政府专项债券、预算内投资等支持范围"⟩
theorem rule_8b2b9d4ca953_54 (e : Evidence) :
    review check_8b2b9d4ca953_54 e = .met ↔ fulfilled check_8b2b9d4ca953_54 e :=
  met_iff check_8b2b9d4ca953_54 e
example : tests check_8b2b9d4ca953_54 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十八条（节选）　城市绿化、路面清扫、车辆清洗应当优先使用再生水。
行动优先性核对
-/
def check_4d01c3ceb63c_28 : Rule := ⟨"城市绿化、路面清扫、车辆清洗", .priority, "优先", "使用再生水"⟩
theorem rule_4d01c3ceb63c_28 (e : Evidence) :
    review check_4d01c3ceb63c_28 e = .met ↔ fulfilled check_4d01c3ceb63c_28 e :=
  met_iff check_4d01c3ceb63c_28 e
example : tests check_4d01c3ceb63c_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十七条（节选）　政府采购监督管理部门会同有关部门制定节能产品、设备政府采购名录，应当优先列入取得节能产品认证证书的产品、设备。
行动优先性核对
-/
def check_bd5974a5473a_57 : Rule := ⟨"政府采购监督管理部门会同有关部门制定节能产品、设备政府采购名录，", .priority, "优先", "列入取得节能产品认证证书的产品、设备"⟩
theorem rule_bd5974a5473a_57 (e : Evidence) :
    review check_bd5974a5473a_57 e = .met ↔ fulfilled check_bd5974a5473a_57 e :=
  met_iff check_bd5974a5473a_57 e
example : tests check_bd5974a5473a_57 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十一条（节选）　各级人民政府，应当严格控制蓄滞洪区内人口的增长，
办理程度核对
-/
def check_0445e0254d69_11 : Rule := ⟨"各级人民政府，", .quality, "严格", "控制蓄滞洪区内人口的增长"⟩
theorem rule_0445e0254d69_11 (e : Evidence) :
    review check_0445e0254d69_11 e = .met ↔ fulfilled check_0445e0254d69_11 e :=
  met_iff check_0445e0254d69_11 e
example : tests check_0445e0254d69_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十三条（节选）　轨道交通工程竣工验收及专项验收合格后，交通运输管理部门应当按照规定组织符合条件的第三方机构进行初期运营前安全评估，
行动与明示依据核对
-/
def check_c1d7edb43805_13 : Rule := ⟨"轨道交通工程竣工验收及专项验收合格后，交通运输管理部门", .reference, "按照规定", "组织符合条件的第三方机构进行初期运营前安全评估"⟩
theorem rule_c1d7edb43805_13 (e : Evidence) :
    review check_c1d7edb43805_13 e = .met ↔ fulfilled check_c1d7edb43805_13 e :=
  met_iff check_c1d7edb43805_13 e
example : tests check_c1d7edb43805_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十八条（节选）　车辆驾驶人、行人、乘车人参与道路交通活动时，应当严格遵守道路交通安全法律、法规规定，
办理程度核对
-/
def check_a97898b6f428_38 : Rule := ⟨"车辆驾驶人、行人、乘车人参与道路交通活动时，", .quality, "严格", "遵守道路交通安全法律、法规规定"⟩
theorem rule_a97898b6f428_38 (e : Evidence) :
    review check_a97898b6f428_38 e = .met ↔ fulfilled check_a97898b6f428_38 e :=
  met_iff check_a97898b6f428_38 e
example : tests check_a97898b6f428_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十五条（节选）　长城参观游览区运营单位应当科学合理设置参观游览路线，
办理程度核对
-/
def check_64f87b800f49_25 : Rule := ⟨"长城参观游览区运营单位", .quality, "科学合理", "设置参观游览路线"⟩
theorem rule_64f87b800f49_25 (e : Evidence) :
    review check_64f87b800f49_25 e = .met ↔ fulfilled check_64f87b800f49_25 e :=
  met_iff check_64f87b800f49_25 e
example : tests check_64f87b800f49_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十九条（节选）　患者及其家属应当按照规定支付院前医疗急救费用。
行动与明示依据核对
-/
def check_846e66bfed8a_39 : Rule := ⟨"患者及其家属", .reference, "按照规定", "支付院前医疗急救费用"⟩
theorem rule_846e66bfed8a_39 (e : Evidence) :
    review check_846e66bfed8a_39 e = .met ↔ fulfilled check_846e66bfed8a_39 e :=
  met_iff check_846e66bfed8a_39 e
example : tests check_846e66bfed8a_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十条（节选）　红十字会应当依法组织志愿者参与现场救护。
行动合法性核对
-/
def check_846e66bfed8a_40 : Rule := ⟨"红十字会", .lawful, "依法", "组织志愿者参与现场救护"⟩
theorem rule_846e66bfed8a_40 (e : Evidence) :
    review check_846e66bfed8a_40 e = .met ↔ fulfilled check_846e66bfed8a_40 e :=
  met_iff check_846e66bfed8a_40 e
example : tests check_846e66bfed8a_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十三条（节选）　影剧院、图书馆、体育场馆、机场、火车站、轨道交通站、景区、商场、宾馆等公共场所应当按照规定配备必要的急救设备、设施，
行动与明示依据核对
-/
def check_846e66bfed8a_43 : Rule := ⟨"影剧院、图书馆、体育场馆、机场、火车站、轨道交通站、景区、商场、宾馆等公共场所", .reference, "按照规定", "配备必要的急救设备、设施"⟩
theorem rule_846e66bfed8a_43 (e : Evidence) :
    review check_846e66bfed8a_43 e = .met ↔ fulfilled check_846e66bfed8a_43 e :=
  met_iff check_846e66bfed8a_43 e
example : tests check_846e66bfed8a_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十九条（节选）　预算信息公开应当统一规范、便于公众查询。
办理程度核对
-/
def check_83d7a4b95db2_39 : Rule := ⟨"预算信息公开", .quality, "统一", "规范、便于公众查询"⟩
theorem rule_83d7a4b95db2_39 (e : Evidence) :
    review check_83d7a4b95db2_39 e = .met ↔ fulfilled check_83d7a4b95db2_39 e :=
  met_iff check_83d7a4b95db2_39 e
example : tests check_83d7a4b95db2_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二十九条（节选）　城乡自办宴席承办者应当依法履行食品安全主体责任，
行动合法性核对
-/
def check_19272fb95564_29 : Rule := ⟨"城乡自办宴席承办者", .lawful, "依法", "履行食品安全主体责任"⟩
theorem rule_19272fb95564_29 (e : Evidence) :
    review check_19272fb95564_29 e = .met ↔ fulfilled check_19272fb95564_29 e :=
  met_iff check_19272fb95564_29 e
example : tests check_19272fb95564_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十三条（节选）　滨海新区应当充分发挥陆海内外联动、海空联动优势和作用，
办理程度核对
-/
def check_3cc4e70e5bb8_23 : Rule := ⟨"滨海新区", .quality, "充分", "发挥陆海内外联动、海空联动优势和作用"⟩
theorem rule_3cc4e70e5bb8_23 (e : Evidence) :
    review check_3cc4e70e5bb8_23 e = .met ↔ fulfilled check_3cc4e70e5bb8_23 e :=
  met_iff check_3cc4e70e5bb8_23 e
example : tests check_3cc4e70e5bb8_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十五条（节选）　滨海新区应当积极支持跨境电子商务、保税贸易、市场采购贸易等新型贸易方式发展，
办理程度核对
-/
def check_3cc4e70e5bb8_35 : Rule := ⟨"滨海新区", .quality, "积极", "支持跨境电子商务、保税贸易、市场采购贸易等新型贸易方式发展"⟩
theorem rule_3cc4e70e5bb8_35 (e : Evidence) :
    review check_3cc4e70e5bb8_35 e = .met ↔ fulfilled check_3cc4e70e5bb8_35 e :=
  met_iff check_3cc4e70e5bb8_35 e
example : tests check_3cc4e70e5bb8_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
