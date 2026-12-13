import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三条（节选）　乡镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法、法律、法规行使职权。
转引依据与办理记录
-/
def check_3763467d367c_3 : Rule :=
  ⟨"乡镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法、法律、法规", "行使职权", .direct⟩
theorem rule_3763467d367c_3 (e : Evidence) :
    documented check_3763467d367c_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_3763467d367c_3.matter = .yes ∧
      e.identified check_3763467d367c_3.basis = .yes ∧ e.fits check_3763467d367c_3.matter check_3763467d367c_3.basis = .yes ∧
      condition check_3763467d367c_3.mode e = true ∧ e.performed check_3763467d367c_3.basis check_3763467d367c_3.action = .yes :=
  documented_iff check_3763467d367c_3 e
example : tests check_3763467d367c_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第三十条（节选）　各市、县、自治县人民代表大会代表建议、批评和意见办理工作参照本条例执行。
参照依据与可比性记录
-/
def check_a51730f02f87_30 : Rule :=
  ⟨"各市、县、自治县人民代表大会代表建议、批评和意见办理工作", "本条例", "执行", .reference⟩
theorem rule_a51730f02f87_30 (e : Evidence) :
    documented check_a51730f02f87_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_a51730f02f87_30.matter = .yes ∧
      e.identified check_a51730f02f87_30.basis = .yes ∧ e.fits check_a51730f02f87_30.matter check_a51730f02f87_30.basis = .yes ∧
      condition check_a51730f02f87_30.mode e = true ∧ e.performed check_a51730f02f87_30.basis check_a51730f02f87_30.action = .yes :=
  documented_iff check_a51730f02f87_30 e
example : tests check_a51730f02f87_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第五条（节选）　省人大常委会讨论、决定重大事项，按照《海南省人民代表大会常务委员会议事规则》规定的程序进行。
转引依据与办理记录
-/
def check_20dd169fba70_5 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", "《海南省人民代表大会常务委员会议事规则》规定的程序", "进行", .direct⟩
theorem rule_20dd169fba70_5 (e : Evidence) :
    documented check_20dd169fba70_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_20dd169fba70_5.matter = .yes ∧
      e.identified check_20dd169fba70_5.basis = .yes ∧ e.fits check_20dd169fba70_5.matter check_20dd169fba70_5.basis = .yes ∧
      condition check_20dd169fba70_5.mode e = true ∧ e.performed check_20dd169fba70_5.basis check_20dd169fba70_5.action = .yes :=
  documented_iff check_20dd169fba70_5 e
example : tests check_20dd169fba70_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十六条（节选）　常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表的人选，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定提名和选举。
转引依据与办理记录
-/
def check_0b5ffb63b6d9_36 : Rule :=
  ⟨"常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表的人选，", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定", "提名和选举", .direct⟩
theorem rule_0b5ffb63b6d9_36 (e : Evidence) :
    documented check_0b5ffb63b6d9_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b5ffb63b6d9_36.matter = .yes ∧
      e.identified check_0b5ffb63b6d9_36.basis = .yes ∧ e.fits check_0b5ffb63b6d9_36.matter check_0b5ffb63b6d9_36.basis = .yes ∧
      condition check_0b5ffb63b6d9_36.mode e = true ∧ e.performed check_0b5ffb63b6d9_36.basis check_0b5ffb63b6d9_36.action = .yes :=
  documented_iff check_0b5ffb63b6d9_36 e
example : tests check_0b5ffb63b6d9_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十九条（节选）　设区的市的人民代表大会及其常务委员会制定地方性法规、民族自治地方的人民代表大会制定自治条例和单行条例的程序，可以参照本条例，由其人民代表大会规定。
参照依据与可比性记录
-/
def check_f96c7ddec92d_79 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定地方性法规、民族自治地方的人民代表大会制定自治条例和单行条例的程序，可以", "本条例", "由其人民代表大会规定", .reference⟩
theorem rule_f96c7ddec92d_79 (e : Evidence) :
    documented check_f96c7ddec92d_79 e = true ↔ e.sameVersion = true ∧ e.inScope check_f96c7ddec92d_79.matter = .yes ∧
      e.identified check_f96c7ddec92d_79.basis = .yes ∧ e.fits check_f96c7ddec92d_79.matter check_f96c7ddec92d_79.basis = .yes ∧
      condition check_f96c7ddec92d_79.mode e = true ∧ e.performed check_f96c7ddec92d_79.basis check_f96c7ddec92d_79.action = .yes :=
  documented_iff check_f96c7ddec92d_79 e
example : tests check_f96c7ddec92d_79 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十条（节选）　有关部门和单位应当与国家出入境证件身份认证服务平台对接，将华侨的护照纳入政务服务和公共服务等领域的身份证件选项，按照国家和省有关规定，依法为华侨办理前款规定的事项。
转引依据与办理记录
-/
def check_ce186ae79d0c_10 : Rule :=
  ⟨"有关部门和单位应当与国家出入境证件身份认证服务平台对接，将华侨的护照纳入政务服务和公共服务等领域的身份证件选项，", "国家和省有关规定", "依法为华侨办理前款规定的事项", .direct⟩
theorem rule_ce186ae79d0c_10 (e : Evidence) :
    documented check_ce186ae79d0c_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce186ae79d0c_10.matter = .yes ∧
      e.identified check_ce186ae79d0c_10.basis = .yes ∧ e.fits check_ce186ae79d0c_10.matter check_ce186ae79d0c_10.basis = .yes ∧
      condition check_ce186ae79d0c_10.mode e = true ∧ e.performed check_ce186ae79d0c_10.basis check_ce186ae79d0c_10.action = .yes :=
  documented_iff check_ce186ae79d0c_10 e
example : tests check_ce186ae79d0c_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十五条（节选）　县级以上人大常委会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，对规范性文件采取依职权主动审查、依申请审查、移送审查、专项审查和联合审查等方式进行审查。
转引依据与办理记录
-/
def check_df5c3177541b_15 : Rule :=
  ⟨"县级以上人大常委会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，对规范性文件采取依职权主动审查、依申请审查、移送审查、专项审查和联合审查等方式进行审查", .direct⟩
theorem rule_df5c3177541b_15 (e : Evidence) :
    documented check_df5c3177541b_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_df5c3177541b_15.matter = .yes ∧
      e.identified check_df5c3177541b_15.basis = .yes ∧ e.fits check_df5c3177541b_15.matter check_df5c3177541b_15.basis = .yes ∧
      condition check_df5c3177541b_15.mode e = true ∧ e.performed check_df5c3177541b_15.basis check_df5c3177541b_15.action = .yes :=
  documented_iff check_df5c3177541b_15 e
example : tests check_df5c3177541b_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十条（节选）　对前款规定超面积使用宅基地的农村集体经济组织成员，其未将超面积使用的土地退还农村集体经济组织之前，农村集体经济组织可以参照所在市、县、自治县确权时该区域的征地补偿标准向土地使用者收取超面积部分的集体土地使用费。
参照依据与可比性记录
-/
def check_21ef2179a007_20 : Rule :=
  ⟨"对前款规定超面积使用宅基地的农村集体经济组织成员，其未将超面积使用的土地退还农村集体经济组织之前，农村集体经济组织可以", "所在市、县、自治县确权时该区域的征地补偿标准", "向土地使用者收取超面积部分的集体土地使用费", .reference⟩
theorem rule_21ef2179a007_20 (e : Evidence) :
    documented check_21ef2179a007_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_21ef2179a007_20.matter = .yes ∧
      e.identified check_21ef2179a007_20.basis = .yes ∧ e.fits check_21ef2179a007_20.matter check_21ef2179a007_20.basis = .yes ∧
      condition check_21ef2179a007_20.mode e = true ∧ e.performed check_21ef2179a007_20.basis check_21ef2179a007_20.action = .yes :=
  documented_iff check_21ef2179a007_20 e
example : tests check_21ef2179a007_20 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第九条（节选）　主管机关对公民的集会、游行、示威申请，应在申请举行日期的2日前，根据《集会游行示威法》和本办法，作出许可或不许可的决定，并书面通知其负责人。
转引依据与办理记录
-/
def check_b0ec215c7918_9 : Rule :=
  ⟨"主管机关对公民的集会、游行、示威申请，应在申请举行日期的2日前，", "《集会游行示威法》和本办法", "作出许可或不许可的决定，并书面通知其负责人", .direct⟩
theorem rule_b0ec215c7918_9 (e : Evidence) :
    documented check_b0ec215c7918_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_b0ec215c7918_9.matter = .yes ∧
      e.identified check_b0ec215c7918_9.basis = .yes ∧ e.fits check_b0ec215c7918_9.matter check_b0ec215c7918_9.basis = .yes ∧
      condition check_b0ec215c7918_9.mode e = true ∧ e.performed check_b0ec215c7918_9.basis check_b0ec215c7918_9.action = .yes :=
  documented_iff check_b0ec215c7918_9 e
example : tests check_b0ec215c7918_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第二十二条（节选）　违反本规定，在红树林湿地外围建设的项目对红树林造成毁坏的，由县级以上人民政府林业等主管部门或者红树林自然保护地管理机构责令改正或者限期治理，并依照本规定第十九条处理。
转引依据与办理记录
-/
def check_81c924884f23_22 : Rule :=
  ⟨"违反本规定，在红树林湿地外围建设的项目对红树林造成毁坏的，由县级以上人民政府林业等主管部门或者红树林自然保护地管理机构责令改正或者限期治理，并", "本规定第十九条", "处理", .direct⟩
theorem rule_81c924884f23_22 (e : Evidence) :
    documented check_81c924884f23_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_81c924884f23_22.matter = .yes ∧
      e.identified check_81c924884f23_22.basis = .yes ∧ e.fits check_81c924884f23_22.matter check_81c924884f23_22.basis = .yes ∧
      condition check_81c924884f23_22.mode e = true ∧ e.performed check_81c924884f23_22.basis check_81c924884f23_22.action = .yes :=
  documented_iff check_81c924884f23_22 e
example : tests check_81c924884f23_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
