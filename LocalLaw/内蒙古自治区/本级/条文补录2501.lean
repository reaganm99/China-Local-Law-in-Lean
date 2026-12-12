import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第九条（节选）　用于支持企业发展的其他专项资金应当优先支持符合条件的中小企业。
行动优先性核对
-/
def check_f5d37619ae8b_9 : Rule := ⟨"用于支持企业发展的其他专项资金", .priority, "优先", "支持符合条件的中小企业"⟩
theorem rule_f5d37619ae8b_9 (e : Evidence) :
    review check_f5d37619ae8b_9 e = .met ↔ fulfilled check_f5d37619ae8b_9 e :=
  met_iff check_f5d37619ae8b_9 e
example : tests check_f5d37619ae8b_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第四十九条（节选）　为了公共利益，征收中小企业房屋和其他不动产的，应当依法给予补偿；
行动合法性核对
-/
def check_f5d37619ae8b_49 : Rule := ⟨"为了公共利益，征收中小企业房屋和其他不动产的，", .lawful, "依法", "给予补偿"⟩
theorem rule_f5d37619ae8b_49 (e : Evidence) :
    review check_f5d37619ae8b_49 e = .met ↔ fulfilled check_f5d37619ae8b_49 e :=
  met_iff check_f5d37619ae8b_49 e
example : tests check_f5d37619ae8b_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十一条（节选）　采用露天剥离方式开采的矿山项目，应当按照要求配备并使用洒水车、高压雾炮等洒水抑尘设备。
行动与明示依据核对
-/
def check_53686dbd0bf8_11 : Rule := ⟨"采用露天剥离方式开采的矿山项目，", .reference, "按照要求", "配备并使用洒水车、高压雾炮等洒水抑尘设备"⟩
theorem rule_53686dbd0bf8_11 (e : Evidence) :
    review check_53686dbd0bf8_11 e = .met ↔ fulfilled check_53686dbd0bf8_11 e :=
  met_iff check_53686dbd0bf8_11 e
example : tests check_53686dbd0bf8_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三十七条（节选）　自治区应当有效发挥人才科创中心和园区的人才集聚优势，
办理程度核对
-/
def check_1ae0a7d47f2d_37 : Rule := ⟨"自治区", .quality, "有效", "发挥人才科创中心和园区的人才集聚优势"⟩
theorem rule_1ae0a7d47f2d_37 (e : Evidence) :
    review check_1ae0a7d47f2d_37 e = .met ↔ fulfilled check_1ae0a7d47f2d_37 e :=
  met_iff check_1ae0a7d47f2d_37 e
example : tests check_1ae0a7d47f2d_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十九条（节选）　有关专门委员会和常务委员会办事机构、工作机构应当依法加强对代表建议、批评和意见的督促办理。
行动合法性核对
-/
def check_9fc243516b90_29 : Rule := ⟨"有关专门委员会和常务委员会办事机构、工作机构", .lawful, "依法", "加强对代表建议、批评和意见的督促办理"⟩
theorem rule_9fc243516b90_29 (e : Evidence) :
    review check_9fc243516b90_29 e = .met ↔ fulfilled check_9fc243516b90_29 e :=
  met_iff check_9fc243516b90_29 e
example : tests check_9fc243516b90_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十条（节选）　代表应当积极参加视察活动，
办理程度核对
-/
def check_353ec9772371_10 : Rule := ⟨"代表", .quality, "积极", "参加视察活动"⟩
theorem rule_353ec9772371_10 (e : Evidence) :
    review check_353ec9772371_10 e = .met ↔ fulfilled check_353ec9772371_10 e :=
  met_iff check_353ec9772371_10 e
example : tests check_353ec9772371_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第九条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_da16ed88b4cb_9 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_da16ed88b4cb_9 (e : Evidence) :
    review check_da16ed88b4cb_9 e = .met ↔ fulfilled check_da16ed88b4cb_9 e :=
  met_iff check_da16ed88b4cb_9 e
example : tests check_da16ed88b4cb_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十七条（节选）　自治区人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_f3c0ede61e6b_27 : Rule := ⟨"自治区人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_f3c0ede61e6b_27 (e : Evidence) :
    review check_f3c0ede61e6b_27 e = .met ↔ fulfilled check_f3c0ede61e6b_27 e :=
  met_iff check_f3c0ede61e6b_27 e
example : tests check_f3c0ede61e6b_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第四条（节选）　促进边境地区高质量发展，应当全面建立完善现代化经济体系、社会治理体系、公共服务体系，
办理程度核对
-/
def check_03e33d7493e5_4 : Rule := ⟨"促进边境地区高质量发展，", .quality, "全面", "建立完善现代化经济体系、社会治理体系、公共服务体系"⟩
theorem rule_03e33d7493e5_4 (e : Evidence) :
    review check_03e33d7493e5_4 e = .met ↔ fulfilled check_03e33d7493e5_4 e :=
  met_iff check_03e33d7493e5_4 e
example : tests check_03e33d7493e5_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第十条（节选）　边境地区应当充分利用发展扶持政策，
办理程度核对
-/
def check_03e33d7493e5_10 : Rule := ⟨"边境地区", .quality, "充分", "利用发展扶持政策"⟩
theorem rule_03e33d7493e5_10 (e : Evidence) :
    review check_03e33d7493e5_10 e = .met ↔ fulfilled check_03e33d7493e5_10 e :=
  met_iff check_03e33d7493e5_10 e
example : tests check_03e33d7493e5_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第十一条（节选）　旗县级以上人民政府应当依法做好促进民族团结进步工作，
行动合法性核对
-/
def check_03e33d7493e5_11 : Rule := ⟨"旗县级以上人民政府", .lawful, "依法", "做好促进民族团结进步工作"⟩
theorem rule_03e33d7493e5_11 (e : Evidence) :
    review check_03e33d7493e5_11 e = .met ↔ fulfilled check_03e33d7493e5_11 e :=
  met_iff check_03e33d7493e5_11 e
example : tests check_03e33d7493e5_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十八条（节选）　元上都遗址的文物保护工程应当依法进行招标，
行动合法性核对
-/
def check_853764cc5acd_18 : Rule := ⟨"元上都遗址的文物保护工程", .lawful, "依法", "进行招标"⟩
theorem rule_853764cc5acd_18 (e : Evidence) :
    review check_853764cc5acd_18 e = .met ↔ fulfilled check_853764cc5acd_18 e :=
  met_iff check_853764cc5acd_18 e
example : tests check_853764cc5acd_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十一条（节选）　建设控制地带内原居住单位和个人，应当严格保护、科学管理、合理利用自然资源，
办理程度核对
-/
def check_853764cc5acd_21 : Rule := ⟨"建设控制地带内原居住单位和个人，", .quality, "严格", "保护、科学管理、合理利用自然资源"⟩
theorem rule_853764cc5acd_21 (e : Evidence) :
    review check_853764cc5acd_21 e = .met ↔ fulfilled check_853764cc5acd_21 e :=
  met_iff check_853764cc5acd_21 e
example : tests check_853764cc5acd_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十二条（节选）　元上都遗址应当严格控制环境容量和游客接待规模，
办理程度核对
-/
def check_853764cc5acd_32 : Rule := ⟨"元上都遗址", .quality, "严格", "控制环境容量和游客接待规模"⟩
theorem rule_853764cc5acd_32 (e : Evidence) :
    review check_853764cc5acd_32 e = .met ↔ fulfilled check_853764cc5acd_32 e :=
  met_iff check_853764cc5acd_32 e
example : tests check_853764cc5acd_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三条（节选）　各级人民政府和全社会应当依法保障公民参加体育健身活动的基本权益，
行动合法性核对
-/
def check_1ed447b22618_3 : Rule := ⟨"各级人民政府和全社会", .lawful, "依法", "保障公民参加体育健身活动的基本权益"⟩
theorem rule_1ed447b22618_3 (e : Evidence) :
    review check_1ed447b22618_3 e = .met ↔ fulfilled check_1ed447b22618_3 e :=
  met_iff check_1ed447b22618_3 e
example : tests check_1ed447b22618_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十四条（节选）　公共图书馆应当充分利用馆藏文献信息，
办理程度核对
-/
def check_f58708f0fc6f_14 : Rule := ⟨"公共图书馆", .quality, "充分", "利用馆藏文献信息"⟩
theorem rule_f58708f0fc6f_14 (e : Evidence) :
    review check_f58708f0fc6f_14 e = .met ↔ fulfilled check_f58708f0fc6f_14 e :=
  met_iff check_f58708f0fc6f_14 e
example : tests check_f58708f0fc6f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第九条（节选）　公路工程建设应当严格执行文物保护相关法律法规的规定，
办理程度核对
-/
def check_4efbf2d4673e_9 : Rule := ⟨"公路工程建设", .quality, "严格", "执行文物保护相关法律法规的规定"⟩
theorem rule_4efbf2d4673e_9 (e : Evidence) :
    review check_4efbf2d4673e_9 e = .met ↔ fulfilled check_4efbf2d4673e_9 e :=
  met_iff check_4efbf2d4673e_9 e
example : tests check_4efbf2d4673e_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十三条（节选）　公路建设资金应当依法加强管理，
行动合法性核对
-/
def check_4efbf2d4673e_13 : Rule := ⟨"公路建设资金", .lawful, "依法", "加强管理"⟩
theorem rule_4efbf2d4673e_13 (e : Evidence) :
    review check_4efbf2d4673e_13 e = .met ↔ fulfilled check_4efbf2d4673e_13 e :=
  met_iff check_4efbf2d4673e_13 e
example : tests check_4efbf2d4673e_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第六十六条（节选）　从事城乡居家社区、机构养老服务，应当依法办理登记等相关手续，
行动合法性核对
-/
def check_91f81fe3da07_66 : Rule := ⟨"从事城乡居家社区、机构养老服务，", .lawful, "依法", "办理登记等相关手续"⟩
theorem rule_91f81fe3da07_66 (e : Evidence) :
    review check_91f81fe3da07_66 e = .met ↔ fulfilled check_91f81fe3da07_66 e :=
  met_iff check_91f81fe3da07_66 e
example : tests check_91f81fe3da07_66 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十五条（节选）　农田水利建设项目，应当优先安排农业节水灌溉建设项目和节水改造项目。
行动优先性核对
-/
def check_39abc3102604_15 : Rule := ⟨"农田水利建设项目，", .priority, "优先", "安排农业节水灌溉建设项目和节水改造项目"⟩
theorem rule_39abc3102604_15 (e : Evidence) :
    review check_39abc3102604_15 e = .met ↔ fulfilled check_39abc3102604_15 e :=
  met_iff check_39abc3102604_15 e
example : tests check_39abc3102604_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第九条（节选）　农用薄膜销售者应当依法建立销售台账，
行动合法性核对
-/
def check_9d63519564a1_9 : Rule := ⟨"农用薄膜销售者", .lawful, "依法", "建立销售台账"⟩
theorem rule_9d63519564a1_9 (e : Evidence) :
    review check_9d63519564a1_9 e = .met ↔ fulfilled check_9d63519564a1_9 e :=
  met_iff check_9d63519564a1_9 e
example : tests check_9d63519564a1_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第十八条（节选）　司法鉴定机构、司法鉴定人应当妥善保管司法鉴定许可证、司法鉴定人执业证，
办理程度核对
-/
def check_0db48b5bed72_18 : Rule := ⟨"司法鉴定机构、司法鉴定人", .quality, "妥善", "保管司法鉴定许可证、司法鉴定人执业证"⟩
theorem rule_0db48b5bed72_18 (e : Evidence) :
    review check_0db48b5bed72_18 e = .met ↔ fulfilled check_0db48b5bed72_18 e :=
  met_iff check_0db48b5bed72_18 e
example : tests check_0db48b5bed72_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十一条（节选）　保护区内的建设项目和与保护区有关的规划应当依法进行环境影响评价。
行动合法性核对
-/
def check_67ce7b90eb86_31 : Rule := ⟨"保护区内的建设项目和与保护区有关的规划", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_67ce7b90eb86_31 (e : Evidence) :
    review check_67ce7b90eb86_31 e = .met ↔ fulfilled check_67ce7b90eb86_31 e :=
  met_iff check_67ce7b90eb86_31 e
example : tests check_67ce7b90eb86_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十二条（节选）　盟行政公署、设区的市以上人民政府及其有关部门制定、修改国土空间规划和相关规划，应当依法进行生态环境影响评价，
行动合法性核对
-/
def check_66d365ca3cf3_12 : Rule := ⟨"盟行政公署、设区的市以上人民政府及其有关部门制定、修改国土空间规划和相关规划，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_66d365ca3cf3_12 (e : Evidence) :
    review check_66d365ca3cf3_12 e = .met ↔ fulfilled check_66d365ca3cf3_12 e :=
  met_iff check_66d365ca3cf3_12 e
example : tests check_66d365ca3cf3_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十九条（节选）　征收个人住宅，被征收人符合住房保障条件的，作出房屋征收决定的设区的市人民政府、旗县级人民政府应当优先给予住房保障。
行动优先性核对
-/
def check_ffa789dfe62e_29 : Rule := ⟨"征收个人住宅，被征收人符合住房保障条件的，作出房屋征收决定的设区的市人民政府、旗县级人民政府", .priority, "优先", "给予住房保障"⟩
theorem rule_ffa789dfe62e_29 (e : Evidence) :
    review check_ffa789dfe62e_29 e = .met ↔ fulfilled check_ffa789dfe62e_29 e :=
  met_iff check_ffa789dfe62e_29 e
example : tests check_ffa789dfe62e_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十一条（节选）　建设用于产权调换的住宅房屋，应当按照不低于国家绿色建筑最低标准进行设计和建设。
行动与明示依据核对
-/
def check_ffa789dfe62e_31 : Rule := ⟨"建设用于产权调换的住宅房屋，", .reference, "按照不低于国家绿色建筑最低标准", "进行设计和建设"⟩
theorem rule_ffa789dfe62e_31 (e : Evidence) :
    review check_ffa789dfe62e_31 e = .met ↔ fulfilled check_ffa789dfe62e_31 e :=
  met_iff check_ffa789dfe62e_31 e
example : tests check_ffa789dfe62e_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十七条（节选）　矿产资源开采、地下工程建设疏干排水量达到规模的，应当依法申请取水许可，
行动合法性核对
-/
def check_68fb8c479f28_17 : Rule := ⟨"矿产资源开采、地下工程建设疏干排水量达到规模的，", .lawful, "依法", "申请取水许可"⟩
theorem rule_68fb8c479f28_17 (e : Evidence) :
    review check_68fb8c479f28_17 e = .met ↔ fulfilled check_68fb8c479f28_17 e :=
  met_iff check_68fb8c479f28_17 e
example : tests check_68fb8c479f28_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第二十条（节选）　取用地下水的单位和个人，应当依法缴纳水资源税。
行动合法性核对
-/
def check_68fb8c479f28_20 : Rule := ⟨"取用地下水的单位和个人，", .lawful, "依法", "缴纳水资源税"⟩
theorem rule_68fb8c479f28_20 (e : Evidence) :
    review check_68fb8c479f28_20 e = .met ↔ fulfilled check_68fb8c479f28_20 e :=
  met_iff check_68fb8c479f28_20 e
example : tests check_68fb8c479f28_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第四条（节选）　房地产开发应当严格执行国土空间规划，
办理程度核对
-/
def check_d7887108c40f_4 : Rule := ⟨"房地产开发", .quality, "严格", "执行国土空间规划"⟩
theorem rule_d7887108c40f_4 (e : Evidence) :
    review check_d7887108c40f_4 e = .met ↔ fulfilled check_d7887108c40f_4 e :=
  met_iff check_d7887108c40f_4 e
example : tests check_d7887108c40f_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十八条（节选）　旗县级以上人民政府应当严格控制新建、改建、扩建排放恶臭的工业类建设项目。
办理程度核对
-/
def check_d4b55fb3a4a9_18 : Rule := ⟨"旗县级以上人民政府", .quality, "严格", "控制新建、改建、扩建排放恶臭的工业类建设项目"⟩
theorem rule_d4b55fb3a4a9_18 (e : Evidence) :
    review check_d4b55fb3a4a9_18 e = .met ↔ fulfilled check_d4b55fb3a4a9_18 e :=
  met_iff check_d4b55fb3a4a9_18 e
example : tests check_d4b55fb3a4a9_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第七条（节选）　自治区人民政府发展改革、工业和信息化、农牧、市场监督管理、统计等部门应当适时对国内外奶业形势、市场需求等进行调研分析、研判和预测，
行动时效性核对
-/
def check_2c16d4a8301a_7 : Rule := ⟨"自治区人民政府发展改革、工业和信息化、农牧、市场监督管理、统计等部门", .timing, "适时", "对国内外奶业形势、市场需求等进行调研分析、研判和预测"⟩
theorem rule_2c16d4a8301a_7 (e : Evidence) :
    review check_2c16d4a8301a_7 e = .met ↔ fulfilled check_2c16d4a8301a_7 e :=
  met_iff check_2c16d4a8301a_7 e
example : tests check_2c16d4a8301a_7 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十一条（节选）　在文物保护范围及建设控制地带的相关建设和修缮活动，应当依法履行相关手续。
行动合法性核对
-/
def check_2e018201071f_51 : Rule := ⟨"在文物保护范围及建设控制地带的相关建设和修缮活动，", .lawful, "依法", "履行相关手续"⟩
theorem rule_2e018201071f_51 (e : Evidence) :
    review check_2e018201071f_51 e = .met ↔ fulfilled check_2e018201071f_51 e :=
  met_iff check_2e018201071f_51 e
example : tests check_2e018201071f_51 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十条（节选）　重要经济目标单位及其行业主管部门，应当依法履行重要经济目标防护义务、职责。
行动合法性核对
-/
def check_1ea174deb3c7_10 : Rule := ⟨"重要经济目标单位及其行业主管部门，", .lawful, "依法", "履行重要经济目标防护义务、职责"⟩
theorem rule_1ea174deb3c7_10 (e : Evidence) :
    review check_1ea174deb3c7_10 e = .met ↔ fulfilled check_1ea174deb3c7_10 e :=
  met_iff check_1ea174deb3c7_10 e
example : tests check_1ea174deb3c7_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十条（节选）　土地承包经营权证严重污损、损坏、遗失的，承包方申请换发、补发的，登记机构应当按照规定予以换发、补发。
行动与明示依据核对
-/
def check_b4e427d19eb2_30 : Rule := ⟨"土地承包经营权证严重污损、损坏、遗失的，承包方申请换发、补发的，登记机构", .reference, "按照规定", "予以换发、补发"⟩
theorem rule_b4e427d19eb2_30 (e : Evidence) :
    review check_b4e427d19eb2_30 e = .met ↔ fulfilled check_b4e427d19eb2_30 e :=
  met_iff check_b4e427d19eb2_30 e
example : tests check_b4e427d19eb2_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第三条（节选）　各级人民政府应当严格执行十分珍惜、合理利用土地和切实保护耕地的基本国策；
办理程度核对
-/
def check_6e04ed47fe64_3 : Rule := ⟨"各级人民政府", .quality, "严格", "执行十分珍惜、合理利用土地和切实保护耕地的基本国策"⟩
theorem rule_6e04ed47fe64_3 (e : Evidence) :
    review check_6e04ed47fe64_3 e = .met ↔ fulfilled check_6e04ed47fe64_3 e :=
  met_iff check_6e04ed47fe64_3 e
example : tests check_6e04ed47fe64_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十四条（节选）　旗县级以上人民政府统计机构和自然资源主管部门应当依法进行土地统计调查，
行动合法性核对
-/
def check_6e04ed47fe64_14 : Rule := ⟨"旗县级以上人民政府统计机构和自然资源主管部门", .lawful, "依法", "进行土地统计调查"⟩
theorem rule_6e04ed47fe64_14 (e : Evidence) :
    review check_6e04ed47fe64_14 e = .met ↔ fulfilled check_6e04ed47fe64_14 e :=
  met_iff check_6e04ed47fe64_14 e
example : tests check_6e04ed47fe64_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当依法保障妇女的权益，
行动合法性核对
-/
def check_f4b089e6a679_4 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", .lawful, "依法", "保障妇女的权益"⟩
theorem rule_f4b089e6a679_4 (e : Evidence) :
    review check_f4b089e6a679_4 e = .met ↔ fulfilled check_f4b089e6a679_4 e :=
  met_iff check_f4b089e6a679_4 e
example : tests check_f4b089e6a679_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十七条（节选）　对于离婚时生活困难的女方，有负担能力的男方应当依法给予适当帮助。
行动合法性核对
-/
def check_f4b089e6a679_57 : Rule := ⟨"对于离婚时生活困难的女方，有负担能力的男方", .lawful, "依法", "给予适当帮助"⟩
theorem rule_f4b089e6a679_57 (e : Evidence) :
    review check_f4b089e6a679_57 e = .met ↔ fulfilled check_f4b089e6a679_57 e :=
  met_iff check_f4b089e6a679_57 e
example : tests check_f4b089e6a679_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十九条（节选）　企业、事业单位、社会组织应当严格执行国家规定的工时制度和休假制度，
办理程度核对
-/
def check_f543a1a9dfc6_19 : Rule := ⟨"企业、事业单位、社会组织", .quality, "严格", "执行国家规定的工时制度和休假制度"⟩
theorem rule_f543a1a9dfc6_19 (e : Evidence) :
    review check_f543a1a9dfc6_19 e = .met ↔ fulfilled check_f543a1a9dfc6_19 e :=
  met_iff check_f543a1a9dfc6_19 e
example : tests check_f543a1a9dfc6_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第四条（节选）　各级人民政府及其教育行政部门、有关部门、学校和其他教育机构，应当依法保障教师享有的权利。
行动合法性核对
-/
def check_ffca3d5b83f3_4 : Rule := ⟨"各级人民政府及其教育行政部门、有关部门、学校和其他教育机构，", .lawful, "依法", "保障教师享有的权利"⟩
theorem rule_ffca3d5b83f3_4 (e : Evidence) :
    review check_ffca3d5b83f3_4 e = .met ↔ fulfilled check_ffca3d5b83f3_4 e :=
  met_iff check_ffca3d5b83f3_4 e
example : tests check_ffca3d5b83f3_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十六条（节选）　森林、林木、林地的所有者和使用者应当依法保护和合理利用森林、林木、林地，
行动合法性核对
-/
def check_b5fc6387a56f_16 : Rule := ⟨"森林、林木、林地的所有者和使用者", .lawful, "依法", "保护和合理利用森林、林木、林地"⟩
theorem rule_b5fc6387a56f_16 (e : Evidence) :
    review check_b5fc6387a56f_16 e = .met ↔ fulfilled check_b5fc6387a56f_16 e :=
  met_iff check_b5fc6387a56f_16 e
example : tests check_b5fc6387a56f_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十八条（节选）　旗县级以上人民政府应当根据消费者权益保护委员会履行法定职能的需要确定其工作机构编制。
行动与明示依据核对
-/
def check_ea70e8b522a3_48 : Rule := ⟨"旗县级以上人民政府", .reference, "根据消费者权益保护委员会履行法定职能的需要", "确定其工作机构编制"⟩
theorem rule_ea70e8b522a3_48 (e : Evidence) :
    review check_ea70e8b522a3_48 e = .met ↔ fulfilled check_ea70e8b522a3_48 e :=
  met_iff check_ea70e8b522a3_48 e
example : tests check_ea70e8b522a3_48 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十三条（节选）　工业园区、经济技术开发区、高新技术开发区、产业聚集区应当统一制定节能规划和能源利用计划，
办理程度核对
-/
def check_bba3928a378a_33 : Rule := ⟨"工业园区、经济技术开发区、高新技术开发区、产业聚集区", .quality, "统一", "制定节能规划和能源利用计划"⟩
theorem rule_bba3928a378a_33 (e : Evidence) :
    review check_bba3928a378a_33 e = .met ↔ fulfilled check_bba3928a378a_33 e :=
  met_iff check_bba3928a378a_33 e
example : tests check_bba3928a378a_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第三条（节选）　公民依法行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_c1c170cfee18_3 : Rule := ⟨"公民依法行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_c1c170cfee18_3 (e : Evidence) :
    review check_c1c170cfee18_3 e = .met ↔ fulfilled check_c1c170cfee18_3 e :=
  met_iff check_c1c170cfee18_3 e
example : tests check_c1c170cfee18_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十八条（节选）　中小学校、幼儿园应当充分利用家长委员会、家长会、家访、家长开放日、家长接待日等各种渠道，
办理程度核对
-/
def check_96cd3e3aa08c_38 : Rule := ⟨"中小学校、幼儿园", .quality, "充分", "利用家长委员会、家长会、家访、家长开放日、家长接待日等各种渠道"⟩
theorem rule_96cd3e3aa08c_38 (e : Evidence) :
    review check_96cd3e3aa08c_38 e = .met ↔ fulfilled check_96cd3e3aa08c_38 e :=
  met_iff check_96cd3e3aa08c_38 e
example : tests check_96cd3e3aa08c_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十四条（节选）　城乡社区应当积极开展各种公益性课外实践活动,促进未成年人身体健康、心理健康、心灵健康。
办理程度核对
-/
def check_96cd3e3aa08c_44 : Rule := ⟨"城乡社区", .quality, "积极", "开展各种公益性课外实践活动,促进未成年人身体健康、心理健康、心灵健康"⟩
theorem rule_96cd3e3aa08c_44 (e : Evidence) :
    review check_96cd3e3aa08c_44 e = .met ↔ fulfilled check_96cd3e3aa08c_44 e :=
  met_iff check_96cd3e3aa08c_44 e
example : tests check_96cd3e3aa08c_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十条（节选）　自治区人民政府、口岸所在地盟行政公署和设区的市人民政府应当依据资源禀赋和实际条件加强口岸城市建设，
行动与明示依据核对
-/
def check_2f8fc2b24433_10 : Rule := ⟨"自治区人民政府、口岸所在地盟行政公署和设区的市人民政府", .reference, "依据资源禀赋和实际条件", "加强口岸城市建设"⟩
theorem rule_2f8fc2b24433_10 (e : Evidence) :
    review check_2f8fc2b24433_10 e = .met ↔ fulfilled check_2f8fc2b24433_10 e :=
  met_iff check_2f8fc2b24433_10 e
example : tests check_2f8fc2b24433_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第九十条（节选）　自治区应当充分利用现有多双边合作机制，
办理程度核对
-/
def check_32c322bcd58d_90 : Rule := ⟨"自治区", .quality, "充分", "利用现有多双边合作机制"⟩
theorem rule_32c322bcd58d_90 (e : Evidence) :
    review check_32c322bcd58d_90 e = .met ↔ fulfilled check_32c322bcd58d_90 e :=
  met_iff check_32c322bcd58d_90 e
example : tests check_32c322bcd58d_90 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第二十条（节选）　引绰济辽工程管理单位与兴安盟行政公署、通辽市人民政府及受水区旗县级人民政府，应当按照自治区人民政府水行政主管部门确定的水量分配方案签订供用水协议。
行动与明示依据核对
-/
def check_41255d3280e0_20 : Rule := ⟨"引绰济辽工程管理单位与兴安盟行政公署、通辽市人民政府及受水区旗县级人民政府，", .reference, "按照自治区人民政府水行政主管部门确定的水量分配方案", "签订供用水协议"⟩
theorem rule_41255d3280e0_20 (e : Evidence) :
    review check_41255d3280e0_20 e = .met ↔ fulfilled check_41255d3280e0_20 e :=
  met_iff check_41255d3280e0_20 e
example : tests check_41255d3280e0_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十六条（节选）　负责体格检查工作的医务人员，应当严格执行应征公民体格检查标准、检查办法和其他有关规定，
办理程度核对
-/
def check_d6f02c8458f9_16 : Rule := ⟨"负责体格检查工作的医务人员，", .quality, "严格", "执行应征公民体格检查标准、检查办法和其他有关规定"⟩
theorem rule_d6f02c8458f9_16 (e : Evidence) :
    review check_d6f02c8458f9_16 e = .met ↔ fulfilled check_d6f02c8458f9_16 e :=
  met_iff check_d6f02c8458f9_16 e
example : tests check_d6f02c8458f9_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十七条（节选）　新兵退回后，盟行政公署、设区的市人民政府征兵办公室应当适时组织军地相关单位进行退兵责任认定，
行动时效性核对
-/
def check_d6f02c8458f9_27 : Rule := ⟨"新兵退回后，盟行政公署、设区的市人民政府征兵办公室", .timing, "适时", "组织军地相关单位进行退兵责任认定"⟩
theorem rule_d6f02c8458f9_27 (e : Evidence) :
    review check_d6f02c8458f9_27 e = .met ↔ fulfilled check_d6f02c8458f9_27 e :=
  met_iff check_d6f02c8458f9_27 e
example : tests check_d6f02c8458f9_27 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十七条（节选）　志愿服务发展基金使用和管理应当依法接受有关部门和社会监督。
行动合法性核对
-/
def check_14c79919037a_47 : Rule := ⟨"志愿服务发展基金使用和管理", .lawful, "依法", "接受有关部门和社会监督"⟩
theorem rule_14c79919037a_47 (e : Evidence) :
    review check_14c79919037a_47 e = .met ↔ fulfilled check_14c79919037a_47 e :=
  met_iff check_14c79919037a_47 e
example : tests check_14c79919037a_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第四十六条（节选）　普通高中教育学校应当严格执行教学计划，
办理程度核对
-/
def check_b3f9693070ff_46 : Rule := ⟨"普通高中教育学校", .quality, "严格", "执行教学计划"⟩
theorem rule_b3f9693070ff_46 (e : Evidence) :
    review check_b3f9693070ff_46 e = .met ↔ fulfilled check_b3f9693070ff_46 e :=
  met_iff check_b3f9693070ff_46 e
example : tests check_b3f9693070ff_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第五条（节选）　国家机关、企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_65c2a0754ffb_5 : Rule := ⟨"国家机关、企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_65c2a0754ffb_5 (e : Evidence) :
    review check_65c2a0754ffb_5 e = .met ↔ fulfilled check_65c2a0754ffb_5 e :=
  met_iff check_65c2a0754ffb_5 e
example : tests check_65c2a0754ffb_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十四条（节选）　机场、车站、地铁站、码头等公共场所，应当规范设置购票区、等候区、出入通道等，
办理程度核对
-/
def check_65c2a0754ffb_44 : Rule := ⟨"机场、车站、地铁站、码头等公共场所，", .quality, "规范", "设置购票区、等候区、出入通道等"⟩
theorem rule_65c2a0754ffb_44 (e : Evidence) :
    review check_65c2a0754ffb_44 e = .met ↔ fulfilled check_65c2a0754ffb_44 e :=
  met_iff check_65c2a0754ffb_44 e
example : tests check_65c2a0754ffb_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第十三条（节选）　旗县级以上人民政府编制土地利用总体规划、城乡规划，应当充分考虑相关旅游项目、设施的空间布局和建设用地要求，
办理程度核对
-/
def check_0a3696357db0_13 : Rule := ⟨"旗县级以上人民政府编制土地利用总体规划、城乡规划，", .quality, "充分", "考虑相关旅游项目、设施的空间布局和建设用地要求"⟩
theorem rule_0a3696357db0_13 (e : Evidence) :
    review check_0a3696357db0_13 e = .met ↔ fulfilled check_0a3696357db0_13 e :=
  met_iff check_0a3696357db0_13 e
example : tests check_0a3696357db0_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十九条（节选）　人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_b0bcb7d13d80_19 : Rule := ⟨"人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_b0bcb7d13d80_19 (e : Evidence) :
    review check_b0bcb7d13d80_19 e = .met ↔ fulfilled check_b0bcb7d13d80_19 e :=
  met_iff check_b0bcb7d13d80_19 e
example : tests check_b0bcb7d13d80_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十条（节选）　城市主干路、中心区、主要商业区、残疾人集中就业单位和集中就读学校等无障碍需求比较集中的区域的人行道，应当按照标准设置盲道，
行动与明示依据核对
-/
def check_98fb0441b9e6_20 : Rule := ⟨"城市主干路、中心区、主要商业区、残疾人集中就业单位和集中就读学校等无障碍需求比较集中的区域的人行道，", .reference, "按照标准", "设置盲道"⟩
theorem rule_98fb0441b9e6_20 (e : Evidence) :
    review check_98fb0441b9e6_20 e = .met ↔ fulfilled check_98fb0441b9e6_20 e :=
  met_iff check_98fb0441b9e6_20 e
example : tests check_98fb0441b9e6_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十六条（节选）　提供公共文化服务的场所应当积极创造条件，
办理程度核对
-/
def check_98fb0441b9e6_26 : Rule := ⟨"提供公共文化服务的场所", .quality, "积极", "创造条件"⟩
theorem rule_98fb0441b9e6_26 (e : Evidence) :
    review check_98fb0441b9e6_26 e = .met ↔ fulfilled check_98fb0441b9e6_26 e :=
  met_iff check_98fb0441b9e6_26 e
example : tests check_98fb0441b9e6_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四条（节选）　国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、未成年人的监护人以及其他组织和个人，应当依法保障未成年人的合法权益。
行动合法性核对
-/
def check_061993441a02_4 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、未成年人的监护人以及其他组织和个人，", .lawful, "依法", "保障未成年人的合法权益"⟩
theorem rule_061993441a02_4 (e : Evidence) :
    review check_061993441a02_4 e = .met ↔ fulfilled check_061993441a02_4 e :=
  met_iff check_061993441a02_4 e
example : tests check_061993441a02_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十条（节选）　学校、幼儿园的教职员工应当严格遵守职业道德规范，
办理程度核对
-/
def check_061993441a02_20 : Rule := ⟨"学校、幼儿园的教职员工", .quality, "严格", "遵守职业道德规范"⟩
theorem rule_061993441a02_20 (e : Evidence) :
    review check_061993441a02_20 e = .met ↔ fulfilled check_061993441a02_20 e :=
  met_iff check_061993441a02_20 e
example : tests check_061993441a02_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十七条（节选）　档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_83290b3f8b79_37 : Rule := ⟨"档案馆提供社会利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_83290b3f8b79_37 (e : Evidence) :
    review check_83290b3f8b79_37 e = .met ↔ fulfilled check_83290b3f8b79_37 e :=
  met_iff check_83290b3f8b79_37 e
example : tests check_83290b3f8b79_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十一条（节选）　森林草原火灾应急预案启动后，有关扑火指挥机构应当合理确定扑救方案，
办理程度核对
-/
def check_462d6246078b_41 : Rule := ⟨"森林草原火灾应急预案启动后，有关扑火指挥机构", .quality, "合理", "确定扑救方案"⟩
theorem rule_462d6246078b_41 (e : Evidence) :
    review check_462d6246078b_41 e = .met ↔ fulfilled check_462d6246078b_41 e :=
  met_iff check_462d6246078b_41 e
example : tests check_462d6246078b_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第九条（节选）　广播、电视、报刊、网络等新闻媒体应当积极宣传报道民营经济组织及其经营者先进事迹，
办理程度核对
-/
def check_0905180b55ea_9 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .quality, "积极", "宣传报道民营经济组织及其经营者先进事迹"⟩
theorem rule_0905180b55ea_9 (e : Evidence) :
    review check_0905180b55ea_9 e = .met ↔ fulfilled check_0905180b55ea_9 e :=
  met_iff check_0905180b55ea_9 e
example : tests check_0905180b55ea_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十三条（节选）　人民法院应当严格落实立案登记制度，
办理程度核对
-/
def check_0905180b55ea_53 : Rule := ⟨"人民法院", .quality, "严格", "落实立案登记制度"⟩
theorem rule_0905180b55ea_53 (e : Evidence) :
    review check_0905180b55ea_53 e = .met ↔ fulfilled check_0905180b55ea_53 e :=
  met_iff check_0905180b55ea_53 e
example : tests check_0905180b55ea_53 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十条（节选）　国家机关、企业事业单位、社会团体和其他组织应当按照谁执法谁普法、谁管理谁普法、谁服务谁普法的原则落实普法责任制，
行动与明示依据核对
-/
def check_b811b8fb2bad_10 : Rule := ⟨"国家机关、企业事业单位、社会团体和其他组织", .reference, "按照谁执法谁普法、谁管理谁普法、谁服务谁普法的原则", "落实普法责任制"⟩
theorem rule_b811b8fb2bad_10 (e : Evidence) :
    review check_b811b8fb2bad_10 e = .met ↔ fulfilled check_b811b8fb2bad_10 e :=
  met_iff check_b811b8fb2bad_10 e
example : tests check_b811b8fb2bad_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十二条（节选）　专职消防队应当按照国家标准建设消防站，
行动与明示依据核对
-/
def check_f1006d1b24f5_52 : Rule := ⟨"专职消防队", .reference, "按照国家标准", "建设消防站"⟩
theorem rule_f1006d1b24f5_52 (e : Evidence) :
    review check_f1006d1b24f5_52 e = .met ↔ fulfilled check_f1006d1b24f5_52 e :=
  met_iff check_f1006d1b24f5_52 e
example : tests check_f1006d1b24f5_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第三十七条（节选）　旗县级以上人民政府组织开展湿地修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_a1bf5b9fc344_37 : Rule := ⟨"旗县级以上人民政府组织开展湿地修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_a1bf5b9fc344_37 (e : Evidence) :
    review check_a1bf5b9fc344_37 e = .met ↔ fulfilled check_a1bf5b9fc344_37 e :=
  met_iff check_a1bf5b9fc344_37 e
example : tests check_a1bf5b9fc344_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十三条（节选）　新建煤矿应当按照绿色矿山标准进行规划、设计、建设和运营管理；
行动与明示依据核对
-/
def check_907ec407a9dd_13 : Rule := ⟨"新建煤矿", .reference, "按照绿色矿山标准", "进行规划、设计、建设和运营管理"⟩
theorem rule_907ec407a9dd_13 (e : Evidence) :
    review check_907ec407a9dd_13 e = .met ↔ fulfilled check_907ec407a9dd_13 e :=
  met_iff check_907ec407a9dd_13 e
example : tests check_907ec407a9dd_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二十八条（节选）　旗县级以上人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_4cac192cc90b_28 : Rule := ⟨"旗县级以上人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_4cac192cc90b_28 (e : Evidence) :
    review check_4cac192cc90b_28 e = .met ↔ fulfilled check_4cac192cc90b_28 e :=
  met_iff check_4cac192cc90b_28 e
example : tests check_4cac192cc90b_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第七条（节选）　电动自行车生产者应当依法落实产品质量主体责任，
行动合法性核对
-/
def check_9139632c2e46_7 : Rule := ⟨"电动自行车生产者", .lawful, "依法", "落实产品质量主体责任"⟩
theorem rule_9139632c2e46_7 (e : Evidence) :
    review check_9139632c2e46_7 e = .met ↔ fulfilled check_9139632c2e46_7 e :=
  met_iff check_9139632c2e46_7 e
example : tests check_9139632c2e46_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十八条（节选）　畜禽定点屠宰厂（场）应当严格执行国家和自治区有关废水、废气、固体废物和噪声污染防治技术标准，
办理程度核对
-/
def check_d307f81e550e_28 : Rule := ⟨"畜禽定点屠宰厂（场）", .quality, "严格", "执行国家和自治区有关废水、废气、固体废物和噪声污染防治技术标准"⟩
theorem rule_d307f81e550e_28 (e : Evidence) :
    review check_d307f81e550e_28 e = .met ↔ fulfilled check_d307f81e550e_28 e :=
  met_iff check_d307f81e550e_28 e
example : tests check_d307f81e550e_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十六条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当严格落实守信激励和失信惩戒措施，
办理程度核对
-/
def check_e2f459ca545e_26 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .quality, "严格", "落实守信激励和失信惩戒措施"⟩
theorem rule_e2f459ca545e_26 (e : Evidence) :
    review check_e2f459ca545e_26 e = .met ↔ fulfilled check_e2f459ca545e_26 e :=
  met_iff check_e2f459ca545e_26 e
example : tests check_e2f459ca545e_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三十八条（节选）　民商事仲裁机构、劳动争议仲裁机构、农村土地承包仲裁机构应当依法开展矛盾纠纷化解工作，
行动合法性核对
-/
def check_e2f459ca545e_38 : Rule := ⟨"民商事仲裁机构、劳动争议仲裁机构、农村土地承包仲裁机构", .lawful, "依法", "开展矛盾纠纷化解工作"⟩
theorem rule_e2f459ca545e_38 (e : Evidence) :
    review check_e2f459ca545e_38 e = .met ↔ fulfilled check_e2f459ca545e_38 e :=
  met_iff check_e2f459ca545e_38 e
example : tests check_e2f459ca545e_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十九条（节选）　一卡通应用场所应当依法加强无障碍设施建设，
行动合法性核对
-/
def check_a74ae414596f_19 : Rule := ⟨"一卡通应用场所", .lawful, "依法", "加强无障碍设施建设"⟩
theorem rule_a74ae414596f_19 (e : Evidence) :
    review check_a74ae414596f_19 e = .met ↔ fulfilled check_a74ae414596f_19 e :=
  met_iff check_a74ae414596f_19 e
example : tests check_a74ae414596f_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十四条（节选）　科协及学会应当积极发挥在科学技术进步中的重要作用，
办理程度核对
-/
def check_f5fc88e3f300_14 : Rule := ⟨"科协及学会", .quality, "积极", "发挥在科学技术进步中的重要作用"⟩
theorem rule_f5fc88e3f300_14 (e : Evidence) :
    review check_f5fc88e3f300_14 e = .met ↔ fulfilled check_f5fc88e3f300_14 e :=
  met_iff check_f5fc88e3f300_14 e
example : tests check_f5fc88e3f300_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十九条（节选）　科协应当依法建立经费收支、财产管理和资助捐赠等专项财务制度,接受有关部门的审计、检查和监督。
行动合法性核对
-/
def check_f5fc88e3f300_19 : Rule := ⟨"科协", .lawful, "依法", "建立经费收支、财产管理和资助捐赠等专项财务制度,接受有关部门的审计、检查和监督"⟩
theorem rule_f5fc88e3f300_19 (e : Evidence) :
    review check_f5fc88e3f300_19 e = .met ↔ fulfilled check_f5fc88e3f300_19 e :=
  met_iff check_f5fc88e3f300_19 e
example : tests check_f5fc88e3f300_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七条（节选）　人民团体、企业事业单位、社会组织、公民应当依法履行筑牢祖国北疆安全稳定屏障的责任和义务。
行动合法性核对
-/
def check_18b607b76238_7 : Rule := ⟨"人民团体、企业事业单位、社会组织、公民", .lawful, "依法", "履行筑牢祖国北疆安全稳定屏障的责任和义务"⟩
theorem rule_18b607b76238_7 (e : Evidence) :
    review check_18b607b76238_7 e = .met ↔ fulfilled check_18b607b76238_7 e :=
  met_iff check_18b607b76238_7 e
example : tests check_18b607b76238_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十三条（节选）　巩固发展民族团结应当全面推进乡村振兴，
办理程度核对
-/
def check_18b607b76238_53 : Rule := ⟨"巩固发展民族团结", .quality, "全面", "推进乡村振兴"⟩
theorem rule_18b607b76238_53 (e : Evidence) :
    review check_18b607b76238_53 e = .met ↔ fulfilled check_18b607b76238_53 e :=
  met_iff check_18b607b76238_53 e
example : tests check_18b607b76238_53 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第四条（节选）　苏木乡镇人民政府、街道办事处应当依法做好本辖区内促进肉业高质量发展的政策落实、宣传服务等相关工作。
行动合法性核对
-/
def check_8c196b277867_4 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .lawful, "依法", "做好本辖区内促进肉业高质量发展的政策落实、宣传服务等相关工作"⟩
theorem rule_8c196b277867_4 (e : Evidence) :
    review check_8c196b277867_4 e = .met ↔ fulfilled check_8c196b277867_4 e :=
  met_iff check_8c196b277867_4 e
example : tests check_8c196b277867_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六条（节选）　嘎查村（牧）民委员会应当依法管理、保护和合理利用属于农牧民集体所有的草原。
行动合法性核对
-/
def check_0a9b6a3c3d84_6 : Rule := ⟨"嘎查村（牧）民委员会", .lawful, "依法", "管理、保护和合理利用属于农牧民集体所有的草原"⟩
theorem rule_0a9b6a3c3d84_6 (e : Evidence) :
    review check_0a9b6a3c3d84_6 e = .met ↔ fulfilled check_0a9b6a3c3d84_6 e :=
  met_iff check_0a9b6a3c3d84_6 e
example : tests check_0a9b6a3c3d84_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十一条（节选）　开采矿产资源的，并应当依法办理有关手续。
行动合法性核对
-/
def check_0a9b6a3c3d84_31 : Rule := ⟨"开采矿产资源的，并", .lawful, "依法", "办理有关手续"⟩
theorem rule_0a9b6a3c3d84_31 (e : Evidence) :
    review check_0a9b6a3c3d84_31 e = .met ↔ fulfilled check_0a9b6a3c3d84_31 e :=
  met_iff check_0a9b6a3c3d84_31 e
example : tests check_0a9b6a3c3d84_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十六条（节选）　草原承包经营者应当合理利用草原，
办理程度核对
-/
def check_0a9b6a3c3d84_46 : Rule := ⟨"草原承包经营者", .quality, "合理", "利用草原"⟩
theorem rule_0a9b6a3c3d84_46 (e : Evidence) :
    review check_0a9b6a3c3d84_46 e = .met ↔ fulfilled check_0a9b6a3c3d84_46 e :=
  met_iff check_0a9b6a3c3d84_46 e
example : tests check_0a9b6a3c3d84_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十六条（节选）　草原管护员应当依法履行草原保护、管理工作职责。
行动合法性核对
-/
def check_0a9b6a3c3d84_56 : Rule := ⟨"草原管护员", .lawful, "依法", "履行草原保护、管理工作职责"⟩
theorem rule_0a9b6a3c3d84_56 (e : Evidence) :
    review check_0a9b6a3c3d84_56 e = .met ↔ fulfilled check_0a9b6a3c3d84_56 e :=
  met_iff check_0a9b6a3c3d84_56 e
example : tests check_0a9b6a3c3d84_56 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第六条（节选）　草原使用者、草原承包经营者是保护草原的主体，应当依法保护和合理利用草原，
行动合法性核对
-/
def check_f8399a4da9b8_6 : Rule := ⟨"草原使用者、草原承包经营者是保护草原的主体，", .lawful, "依法", "保护和合理利用草原"⟩
theorem rule_f8399a4da9b8_6 (e : Evidence) :
    review check_f8399a4da9b8_6 e = .met ↔ fulfilled check_f8399a4da9b8_6 e :=
  met_iff check_f8399a4da9b8_6 e
example : tests check_f8399a4da9b8_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十一条（节选）　因开采矿产资源导致矿区生态破坏的，采矿权人应当依法履行生态修复义务，
行动合法性核对
-/
def check_25760ed43daa_21 : Rule := ⟨"因开采矿产资源导致矿区生态破坏的，采矿权人", .lawful, "依法", "履行生态修复义务"⟩
theorem rule_25760ed43daa_21 (e : Evidence) :
    review check_25760ed43daa_21 e = .met ↔ fulfilled check_25760ed43daa_21 e :=
  met_iff check_25760ed43daa_21 e
example : tests check_25760ed43daa_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十六条（节选）　各级人民政府应当依法保护地震监测设施和观测环境，
行动合法性核对
-/
def check_92768b507d8b_16 : Rule := ⟨"各级人民政府", .lawful, "依法", "保护地震监测设施和观测环境"⟩
theorem rule_92768b507d8b_16 (e : Evidence) :
    review check_92768b507d8b_16 e = .met ↔ fulfilled check_92768b507d8b_16 e :=
  met_iff check_92768b507d8b_16 e
example : tests check_92768b507d8b_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十一条（节选）　非物质文化遗产收藏、研究机构以及其他文化事业机构，应当妥善保护和管理非物质文化遗产资料、实物和场所等。
办理程度核对
-/
def check_6aff1fe5dfaf_51 : Rule := ⟨"非物质文化遗产收藏、研究机构以及其他文化事业机构，", .quality, "妥善", "保护和管理非物质文化遗产资料、实物和场所等"⟩
theorem rule_6aff1fe5dfaf_51 (e : Evidence) :
    review check_6aff1fe5dfaf_51 e = .met ↔ fulfilled check_6aff1fe5dfaf_51 e :=
  met_iff check_6aff1fe5dfaf_51 e
example : tests check_6aff1fe5dfaf_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十四条（节选）　对于涉及国家秘密的非物质文化遗产代表性项目，应当依法确定密级，
行动合法性核对
-/
def check_6aff1fe5dfaf_54 : Rule := ⟨"对于涉及国家秘密的非物质文化遗产代表性项目，", .lawful, "依法", "确定密级"⟩
theorem rule_6aff1fe5dfaf_54 (e : Evidence) :
    review check_6aff1fe5dfaf_54 e = .met ↔ fulfilled check_6aff1fe5dfaf_54 e :=
  met_iff check_6aff1fe5dfaf_54 e
example : tests check_6aff1fe5dfaf_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第八条（节选）　供电企业和电力用户应当根据平等自愿、协商一致的原则签订供用电合同，
行动与明示依据核对
-/
def check_e2c2f9f0e4c1_8 : Rule := ⟨"供电企业和电力用户", .reference, "根据平等自愿、协商一致的原则", "签订供用电合同"⟩
theorem rule_e2c2f9f0e4c1_8 (e : Evidence) :
    review check_e2c2f9f0e4c1_8 e = .met ↔ fulfilled check_e2c2f9f0e4c1_8 e :=
  met_iff check_e2c2f9f0e4c1_8 e
example : tests check_e2c2f9f0e4c1_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第十四条（节选）　胡杨林保护规划的编制，应当依法履行公众参与、专家论证、风险评估、合法性审查、集体讨论决定等程序。
行动合法性核对
-/
def check_8a02c131fe2b_14 : Rule := ⟨"胡杨林保护规划的编制，", .lawful, "依法", "履行公众参与、专家论证、风险评估、合法性审查、集体讨论决定等程序"⟩
theorem rule_8a02c131fe2b_14 (e : Evidence) :
    review check_8a02c131fe2b_14 e = .met ↔ fulfilled check_8a02c131fe2b_14 e :=
  met_iff check_8a02c131fe2b_14 e
example : tests check_8a02c131fe2b_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十三条（节选）　确需占用胡杨林地的，应当依法办理用地、用林审批手续，
行动合法性核对
-/
def check_8a02c131fe2b_33 : Rule := ⟨"确需占用胡杨林地的，", .lawful, "依法", "办理用地、用林审批手续"⟩
theorem rule_8a02c131fe2b_33 (e : Evidence) :
    review check_8a02c131fe2b_33 e = .met ↔ fulfilled check_8a02c131fe2b_33 e :=
  met_iff check_8a02c131fe2b_33 e
example : tests check_8a02c131fe2b_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第七条（节选）　苏木乡镇人民政府、街道办事处应当依法做好本辖区内的饮用水水源保护工作。
行动合法性核对
-/
def check_c8d78feeb680_7 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .lawful, "依法", "做好本辖区内的饮用水水源保护工作"⟩
theorem rule_c8d78feeb680_7 (e : Evidence) :
    review check_c8d78feeb680_7 e = .met ↔ fulfilled check_c8d78feeb680_7 e :=
  met_iff check_c8d78feeb680_7 e
example : tests check_c8d78feeb680_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第二十六条（节选）　发展改革、生态环境、水行政、住房城乡建设等有关部门应当优先安排饮用水水源保护区环境治理项目。
行动优先性核对
-/
def check_c8d78feeb680_26 : Rule := ⟨"发展改革、生态环境、水行政、住房城乡建设等有关部门", .priority, "优先", "安排饮用水水源保护区环境治理项目"⟩
theorem rule_c8d78feeb680_26 (e : Evidence) :
    review check_c8d78feeb680_26 e = .met ↔ fulfilled check_c8d78feeb680_26 e :=
  met_iff check_c8d78feeb680_26 e
example : tests check_c8d78feeb680_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第二十八条（节选）　从事畜禽养殖的单位和个人，应当科学开展畜禽粪污无害化处理和资源化利用，
办理程度核对
-/
def check_25dcaf5699e7_28 : Rule := ⟨"从事畜禽养殖的单位和个人，", .quality, "科学", "开展畜禽粪污无害化处理和资源化利用"⟩
theorem rule_25dcaf5699e7_28 (e : Evidence) :
    review check_25dcaf5699e7_28 e = .met ↔ fulfilled check_25dcaf5699e7_28 e :=
  met_iff check_25dcaf5699e7_28 e
example : tests check_25dcaf5699e7_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
