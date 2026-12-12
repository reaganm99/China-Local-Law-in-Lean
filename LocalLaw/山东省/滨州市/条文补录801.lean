import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第五条（节选）　市场监管部门负责中小学校、校外配餐机构、校外托管机构的食品安全监督管理工作。
直接负责事项
-/
def check_04e56690c44c_5 : Rule := ⟨.direct, "市场监管部门", "中小学校、校外配餐机构、校外托管机构的食品安全监督管理工作"⟩
theorem rule_04e56690c44c_5 (x : Record) :
    assess check_04e56690c44c_5 x = .missing ↔
      x.inScope check_04e56690c44c_5.office check_04e56690c44c_5.matter = .yes ∧
      allocation check_04e56690c44c_5 x = .yes ∧ x.performed check_04e56690c44c_5.office check_04e56690c44c_5.matter = .no :=
  missing_iff _ _
example : tests check_04e56690c44c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第四条（节选）　发展改革、工业和信息化、公安、财政、自然资源规划、生态环境、市场监督管理、应急管理、城市管理等部门和气象主管机构应当按照各自职责，做好供热管理的相关工作。
职责分工事项
-/
def check_5d7cb166ef77_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、财政、自然资源规划、生态环境、市场监督管理、应急管理、城市管理等部门和气象主管机构", "做好供热管理的相关工作"⟩
theorem rule_5d7cb166ef77_4 (x : Record) :
    assess check_5d7cb166ef77_4 x = .missing ↔
      x.inScope check_5d7cb166ef77_4.office check_5d7cb166ef77_4.matter = .yes ∧
      allocation check_5d7cb166ef77_4 x = .yes ∧ x.performed check_5d7cb166ef77_4.office check_5d7cb166ef77_4.matter = .no :=
  missing_iff _ _
example : tests check_5d7cb166ef77_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第六条（节选）　市、有关县（市、区）人民政府文化和旅游主管部门负责本行政区域内吕剧文化保护传承工作。
直接负责事项
-/
def check_a942eebba908_6 : Rule := ⟨.direct, "市、有关县（市、区）人民政府文化和旅游主管部门", "本行政区域内吕剧文化保护传承工作"⟩
theorem rule_a942eebba908_6 (x : Record) :
    assess check_a942eebba908_6 x = .missing ↔
      x.inScope check_a942eebba908_6.office check_a942eebba908_6.matter = .yes ∧
      allocation check_a942eebba908_6 x = .yes ∧ x.performed check_a942eebba908_6.office check_a942eebba908_6.matter = .no :=
  missing_iff _ _
example : tests check_a942eebba908_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第五条（节选）　市场监督管理部门负责停车收费的监督管理工作。
直接负责事项
-/
def check_7656ce213235_5 : Rule := ⟨.direct, "市场监督管理部门", "停车收费的监督管理工作"⟩
theorem rule_7656ce213235_5 (x : Record) :
    assess check_7656ce213235_5 x = .missing ↔
      x.inScope check_7656ce213235_5.office check_7656ce213235_5.matter = .yes ∧
      allocation check_7656ce213235_5 x = .yes ∧ x.performed check_7656ce213235_5.office check_7656ce213235_5.matter = .no :=
  missing_iff _ _
example : tests check_7656ce213235_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第五条（节选）　农业农村主管部门负责本行政区域内冬枣产业发展的统筹协调、监督指导等工作。
直接负责事项
-/
def check_e613b7ffa3e3_5 : Rule := ⟨.direct, "农业农村主管部门", "本行政区域内冬枣产业发展的统筹协调、监督指导等工作"⟩
theorem rule_e613b7ffa3e3_5 (x : Record) :
    assess check_e613b7ffa3e3_5 x = .missing ↔
      x.inScope check_e613b7ffa3e3_5.office check_e613b7ffa3e3_5.matter = .yes ∧
      allocation check_e613b7ffa3e3_5 x = .yes ∧ x.performed check_e613b7ffa3e3_5.office check_e613b7ffa3e3_5.matter = .no :=
  missing_iff _ _
example : tests check_e613b7ffa3e3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第五条（节选）　县城乡规划主管部门负责本行政区域的城乡规划管理工作。
直接负责事项
-/
def check_0c9ba6bfcf7f_5 : Rule := ⟨.direct, "县城乡规划主管部门", "本行政区域的城乡规划管理工作"⟩
theorem rule_0c9ba6bfcf7f_5 (x : Record) :
    assess check_0c9ba6bfcf7f_5 x = .missing ↔
      x.inScope check_0c9ba6bfcf7f_5.office check_0c9ba6bfcf7f_5.matter = .yes ∧
      allocation check_0c9ba6bfcf7f_5 x = .yes ∧ x.performed check_0c9ba6bfcf7f_5.office check_0c9ba6bfcf7f_5.matter = .no :=
  missing_iff _ _
example : tests check_0c9ba6bfcf7f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第四条（节选）　市城市管理行政执法、公安机关交通管理以及住房和城乡建设、规划等行政主管部门按照各自职责，负责市城区道路管理工作。
职责分工事项
-/
def check_ab4a4b09ee0a_4 : Rule := ⟨.allocated, "市城市管理行政执法、公安机关交通管理以及住房和城乡建设、规划等行政主管部门", "负责市城区道路管理工作"⟩
theorem rule_ab4a4b09ee0a_4 (x : Record) :
    assess check_ab4a4b09ee0a_4 x = .missing ↔
      x.inScope check_ab4a4b09ee0a_4.office check_ab4a4b09ee0a_4.matter = .yes ∧
      allocation check_ab4a4b09ee0a_4 x = .yes ∧ x.performed check_ab4a4b09ee0a_4.office check_ab4a4b09ee0a_4.matter = .no :=
  missing_iff _ _
example : tests check_ab4a4b09ee0a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第六条（节选）　市、县（市）人民政府自然资源规划部门负责城市景观风貌保护工作。
直接负责事项
-/
def check_6b1adc7dcc75_6 : Rule := ⟨.direct, "市、县（市）人民政府自然资源规划部门", "城市景观风貌保护工作"⟩
theorem rule_6b1adc7dcc75_6 (x : Record) :
    assess check_6b1adc7dcc75_6 x = .missing ↔
      x.inScope check_6b1adc7dcc75_6.office check_6b1adc7dcc75_6.matter = .yes ∧
      allocation check_6b1adc7dcc75_6 x = .yes ∧ x.performed check_6b1adc7dcc75_6.office check_6b1adc7dcc75_6.matter = .no :=
  missing_iff _ _
example : tests check_6b1adc7dcc75_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十三条（节选）　市、县（市、区）人民政府住房城乡建设部门负责组织编制本行政区域内总体城市设计、重点地区城市设计。
直接负责事项
-/
def check_6b1adc7dcc75_13 : Rule := ⟨.direct, "市、县（市、区）人民政府住房城乡建设部门", "组织编制本行政区域内总体城市设计、重点地区城市设计"⟩
theorem rule_6b1adc7dcc75_13 (x : Record) :
    assess check_6b1adc7dcc75_13 x = .missing ↔
      x.inScope check_6b1adc7dcc75_13.office check_6b1adc7dcc75_13.matter = .yes ∧
      allocation check_6b1adc7dcc75_13 x = .yes ∧ x.performed check_6b1adc7dcc75_13.office check_6b1adc7dcc75_13.matter = .no :=
  missing_iff _ _
example : tests check_6b1adc7dcc75_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第三条（节选）　县（市、区）城市绿化行政主管部门负责本辖区内的城市绿地管理工作。
直接负责事项
-/
def check_2047fc9d98bc_3 : Rule := ⟨.direct, "县（市、区）城市绿化行政主管部门", "本辖区内的城市绿地管理工作"⟩
theorem rule_2047fc9d98bc_3 (x : Record) :
    assess check_2047fc9d98bc_3 x = .missing ↔
      x.inScope check_2047fc9d98bc_3.office check_2047fc9d98bc_3.matter = .yes ∧
      allocation check_2047fc9d98bc_3 x = .yes ∧ x.performed check_2047fc9d98bc_3.office check_2047fc9d98bc_3.matter = .no :=
  missing_iff _ _
example : tests check_2047fc9d98bc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第五条（节选）　市城镇容貌和环境卫生行政主管部门负责全市城镇容貌和环境卫生管理工作。
直接负责事项
-/
def check_2db1b8a357d7_5 : Rule := ⟨.direct, "市城镇容貌和环境卫生行政主管部门", "全市城镇容貌和环境卫生管理工作"⟩
theorem rule_2db1b8a357d7_5 (x : Record) :
    assess check_2db1b8a357d7_5 x = .missing ↔
      x.inScope check_2db1b8a357d7_5.office check_2db1b8a357d7_5.matter = .yes ∧
      allocation check_2db1b8a357d7_5 x = .yes ∧ x.performed check_2db1b8a357d7_5.office check_2db1b8a357d7_5.matter = .no :=
  missing_iff _ _
example : tests check_2db1b8a357d7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第六条（节选）　住房城乡建设部门负责房屋建筑工程施工及拆除、有关市政基础设施建设等建设工程扬尘污染防治的监督管理。
直接负责事项
-/
def check_1135f33da792_6 : Rule := ⟨.direct, "住房城乡建设部门", "房屋建筑工程施工及拆除、有关市政基础设施建设等建设工程扬尘污染防治的监督管理"⟩
theorem rule_1135f33da792_6 (x : Record) :
    assess check_1135f33da792_6 x = .missing ↔
      x.inScope check_1135f33da792_6.office check_1135f33da792_6.matter = .yes ∧
      allocation check_1135f33da792_6 x = .yes ∧ x.performed check_1135f33da792_6.office check_1135f33da792_6.matter = .no :=
  missing_iff _ _
example : tests check_1135f33da792_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第六条（节选）　发展改革、工业和信息化、住房城乡建设、交通运输、城乡水务、农业农村、文化和旅游、行政审批服务、城市管理等部门按照各自职责，做好海岸带生态保护、利用与管理的有关工作。
职责分工事项
-/
def check_f21cdff5701b_6 : Rule := ⟨.allocated, "发展改革、工业和信息化、住房城乡建设、交通运输、城乡水务、农业农村、文化和旅游、行政审批服务、城市管理等部门", "做好海岸带生态保护、利用与管理的有关工作"⟩
theorem rule_f21cdff5701b_6 (x : Record) :
    assess check_f21cdff5701b_6 x = .missing ↔
      x.inScope check_f21cdff5701b_6.office check_f21cdff5701b_6.matter = .yes ∧
      allocation check_f21cdff5701b_6 x = .yes ∧ x.performed check_f21cdff5701b_6.office check_f21cdff5701b_6.matter = .no :=
  missing_iff _ _
example : tests check_f21cdff5701b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第六条（节选）　海洋发展和渔业主管部门负责海洋牧场的综合管理工作。
直接负责事项
-/
def check_32e6baa2528e_6 : Rule := ⟨.direct, "海洋发展和渔业主管部门", "海洋牧场的综合管理工作"⟩
theorem rule_32e6baa2528e_6 (x : Record) :
    assess check_32e6baa2528e_6 x = .missing ↔
      x.inScope check_32e6baa2528e_6.office check_32e6baa2528e_6.matter = .yes ∧
      allocation check_32e6baa2528e_6 x = .yes ∧ x.performed check_32e6baa2528e_6.office check_32e6baa2528e_6.matter = .no :=
  missing_iff _ _
example : tests check_32e6baa2528e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第七条（节选）　市、县（区）、乡镇人民政府负责本行政区域内的革命遗址遗迹保护管理工作。
直接负责事项
-/
def check_c429629f25af_7 : Rule := ⟨.direct, "市、县（区）、乡镇人民政府", "本行政区域内的革命遗址遗迹保护管理工作"⟩
theorem rule_c429629f25af_7 (x : Record) :
    assess check_c429629f25af_7 x = .missing ↔
      x.inScope check_c429629f25af_7.office check_c429629f25af_7.matter = .yes ∧
      allocation check_c429629f25af_7 x = .yes ∧ x.performed check_c429629f25af_7.office check_c429629f25af_7.matter = .no :=
  missing_iff _ _
example : tests check_c429629f25af_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第五条（节选）　市人民政府市容环境卫生行政主管部门负责全市行政区域内生活垃圾分类管理工作的指导协调和监督管理。
直接负责事项
-/
def check_d22a4a909097_5 : Rule := ⟨.direct, "市人民政府市容环境卫生行政主管部门", "全市行政区域内生活垃圾分类管理工作的指导协调和监督管理"⟩
theorem rule_d22a4a909097_5 (x : Record) :
    assess check_d22a4a909097_5 x = .missing ↔
      x.inScope check_d22a4a909097_5.office check_d22a4a909097_5.matter = .yes ∧
      allocation check_d22a4a909097_5 x = .yes ∧ x.performed check_d22a4a909097_5.office check_d22a4a909097_5.matter = .no :=
  missing_iff _ _
example : tests check_d22a4a909097_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第四条（节选）　教育、工业和信息化、公安、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、应急管理、行政审批服务、消防救援等部门按照各自职责做好相关工作。
职责分工事项
-/
def check_292afea25931_4 : Rule := ⟨.allocated, "教育、工业和信息化、公安、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、应急管理、行政审批服务、消防救援等部门", "做好相关工作"⟩
theorem rule_292afea25931_4 (x : Record) :
    assess check_292afea25931_4 x = .missing ↔
      x.inScope check_292afea25931_4.office check_292afea25931_4.matter = .yes ∧
      allocation check_292afea25931_4 x = .yes ∧ x.performed check_292afea25931_4.office check_292afea25931_4.matter = .no :=
  missing_iff _ _
example : tests check_292afea25931_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
