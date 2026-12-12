import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第三十条（节选）　净月区管委会应当加强净月潭风景区保护管理信息化建设，
加强工作力度核对
-/
def check_af72032b615f_30 : Rule := ⟨"净月区管委会", .strengthen, "加强", "净月潭风景区保护管理信息化建设"⟩
theorem rule_af72032b615f_30 (e : Evidence) :
    review check_af72032b615f_30 e = .met ↔ fulfilled check_af72032b615f_30 e :=
  met_iff check_af72032b615f_30 e
example : tests check_af72032b615f_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十四条（节选）　市、县（市）区人民政府应当加大农业科技投入，
加强工作力度核对
-/
def check_d99aee4c0f45_14 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加大", "农业科技投入"⟩
theorem rule_d99aee4c0f45_14 (e : Evidence) :
    review check_d99aee4c0f45_14 e = .met ↔ fulfilled check_d99aee4c0f45_14 e :=
  met_iff check_d99aee4c0f45_14 e
example : tests check_d99aee4c0f45_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十七条（节选）　市、县（市）区、乡（镇）人民政府应当支持因地制宜发展畜牧养殖、屠宰和精深加工，
支持职责核对
-/
def check_d99aee4c0f45_17 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .assistance, "支持", "因地制宜发展畜牧养殖、屠宰和精深加工"⟩
theorem rule_d99aee4c0f45_17 (e : Evidence) :
    review check_d99aee4c0f45_17 e = .met ↔ fulfilled check_d99aee4c0f45_17 e :=
  met_iff check_d99aee4c0f45_17 e
example : tests check_d99aee4c0f45_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十八条（节选）　市、县（市）区、乡（镇）人民政府应当统筹规划、建设、管护农村道路及垃圾污水处理、供水、供电、供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施，
统筹职责核对
-/
def check_d99aee4c0f45_28 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .coordination, "统筹", "规划、建设、管护农村道路及垃圾污水处理、供水、供电、供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施"⟩
theorem rule_d99aee4c0f45_28 (e : Evidence) :
    review check_d99aee4c0f45_28 e = .met ↔ fulfilled check_d99aee4c0f45_28 e :=
  met_iff check_d99aee4c0f45_28 e
example : tests check_d99aee4c0f45_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十二条（节选）　县（市）区、乡（镇）人民政府应当组织村民委员会、农村集体经济组织根据人口规模、经济发展等因素，
组织职责核对
-/
def check_d99aee4c0f45_32 : Rule := ⟨"县（市）区、乡（镇）人民政府", .coordination, "组织", "村民委员会、农村集体经济组织根据人口规模、经济发展等因素"⟩
theorem rule_d99aee4c0f45_32 (e : Evidence) :
    review check_d99aee4c0f45_32 e = .met ↔ fulfilled check_d99aee4c0f45_32 e :=
  met_iff check_d99aee4c0f45_32 e
example : tests check_d99aee4c0f45_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十七条（节选）　市、县（市）区人民政府应当推动优质教育资源城乡共享，
推动职责核对
-/
def check_d99aee4c0f45_37 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "优质教育资源城乡共享"⟩
theorem rule_d99aee4c0f45_37 (e : Evidence) :
    review check_d99aee4c0f45_37 e = .met ↔ fulfilled check_d99aee4c0f45_37 e :=
  met_iff check_d99aee4c0f45_37 e
example : tests check_d99aee4c0f45_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十九条（节选）　市、县（市）区人民政府应当推动乡村人才振兴，
推动职责核对
-/
def check_d99aee4c0f45_49 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "乡村人才振兴"⟩
theorem rule_d99aee4c0f45_49 (e : Evidence) :
    review check_d99aee4c0f45_49 e = .met ↔ fulfilled check_d99aee4c0f45_49 e :=
  met_iff check_d99aee4c0f45_49 e
example : tests check_d99aee4c0f45_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十六条（节选）　市、县（市）区人民政府应当推进节约集约用地，
推进职责核对
-/
def check_d99aee4c0f45_56 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推进", "节约集约用地"⟩
theorem rule_d99aee4c0f45_56 (e : Evidence) :
    review check_d99aee4c0f45_56 e = .met ↔ fulfilled check_d99aee4c0f45_56 e :=
  met_iff check_d99aee4c0f45_56 e
example : tests check_d99aee4c0f45_56 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第二十九条（节选）　市、县（市）区人民政府应当推动乡村人才振兴，
推动职责核对
-/
def check_fd0676113048_29 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "乡村人才振兴"⟩
theorem rule_fd0676113048_29 (e : Evidence) :
    review check_fd0676113048_29 e = .met ↔ fulfilled check_fd0676113048_29 e :=
  met_iff check_fd0676113048_29 e
example : tests check_fd0676113048_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十一条（节选）　分组审议时，提请机关应当派人到会听取意见，
派员职责核对
-/
def check_ca8334b4bb06_21 : Rule := ⟨"分组审议时，提请机关", .delegation, "派人", "到会听取意见"⟩
theorem rule_ca8334b4bb06_21 (e : Evidence) :
    review check_ca8334b4bb06_21 e = .met ↔ fulfilled check_ca8334b4bb06_21 e :=
  met_iff check_ca8334b4bb06_21 e
example : tests check_ca8334b4bb06_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十四条（节选）　市、县（市）区人民政府应当加大对中小投资者权益的保护力度，
加强工作力度核对
-/
def check_45549668c7df_14 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加大", "对中小投资者权益的保护力度"⟩
theorem rule_45549668c7df_14 (e : Evidence) :
    review check_45549668c7df_14 e = .met ↔ fulfilled check_45549668c7df_14 e :=
  met_iff check_45549668c7df_14 e
example : tests check_45549668c7df_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十五条（节选）　市、县（市）区人民政府及有关部门应当支持有需求的企业创新用工模式，
支持职责核对
-/
def check_45549668c7df_55 : Rule := ⟨"市、县（市）区人民政府及有关部门", .assistance, "支持", "有需求的企业创新用工模式"⟩
theorem rule_45549668c7df_55 (e : Evidence) :
    review check_45549668c7df_55 e = .met ↔ fulfilled check_45549668c7df_55 e :=
  met_iff check_45549668c7df_55 e
example : tests check_45549668c7df_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十七条（节选）　市、县（市）区人民政府及其有关部门应当促进文化繁荣发展，
促进职责核对
-/
def check_45549668c7df_57 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .promotion, "促进", "文化繁荣发展"⟩
theorem rule_45549668c7df_57 (e : Evidence) :
    review check_45549668c7df_57 e = .met ↔ fulfilled check_45549668c7df_57 e :=
  met_iff check_45549668c7df_57 e
example : tests check_45549668c7df_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十八条（节选）　市、县（市）区人民政府应当强化生态文明建设监督保障，
加强工作力度核对
-/
def check_45549668c7df_58 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "强化", "生态文明建设监督保障"⟩
theorem rule_45549668c7df_58 (e : Evidence) :
    review check_45549668c7df_58 e = .met ↔ fulfilled check_45549668c7df_58 e :=
  met_iff check_45549668c7df_58 e
example : tests check_45549668c7df_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第十条（节选）　市住房公积金管理中心和受委托办理住房公积金金融业务的商业银行，应当加强数字化建设，
加强工作力度核对
-/
def check_d5befb561a8b_10 : Rule := ⟨"市住房公积金管理中心和受委托办理住房公积金金融业务的商业银行，", .strengthen, "加强", "数字化建设"⟩
theorem rule_d5befb561a8b_10 (e : Evidence) :
    review check_d5befb561a8b_10 e = .met ↔ fulfilled check_d5befb561a8b_10 e :=
  met_iff check_d5befb561a8b_10 e
example : tests check_d5befb561a8b_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十条（节选）　市、县（市）区城市供水主管部门应当统筹协调城市供水设施的建设、改造。
统筹协调职责核对
-/
def check_7b8391d0e3f8_10 : Rule := ⟨"市、县（市）区城市供水主管部门", .coordination, "统筹协调", "城市供水设施的建设、改造"⟩
theorem rule_7b8391d0e3f8_10 (e : Evidence) :
    review check_7b8391d0e3f8_10 e = .met ↔ fulfilled check_7b8391d0e3f8_10 e :=
  met_iff check_7b8391d0e3f8_10 e
example : tests check_7b8391d0e3f8_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第五条（节选）　中小企业的有关行业协会、商会应当加强行业自律管理，
加强工作力度核对
-/
def check_4fb0b796d6ac_5 : Rule := ⟨"中小企业的有关行业协会、商会", .strengthen, "加强", "行业自律管理"⟩
theorem rule_4fb0b796d6ac_5 (e : Evidence) :
    review check_4fb0b796d6ac_5 e = .met ↔ fulfilled check_4fb0b796d6ac_5 e :=
  met_iff check_4fb0b796d6ac_5 e
example : tests check_4fb0b796d6ac_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十六条（节选）　市、县（市）区人民政府应当推动建立校企合作对接机制，
推动职责核对
-/
def check_4fb0b796d6ac_36 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "建立校企合作对接机制"⟩
theorem rule_4fb0b796d6ac_36 (e : Evidence) :
    review check_4fb0b796d6ac_36 e = .met ↔ fulfilled check_4fb0b796d6ac_36 e :=
  met_iff check_4fb0b796d6ac_36 e
example : tests check_4fb0b796d6ac_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第七条（节选）　居（村）民委员会、业主委员会、物业服务企业应当协助有关部门做好养犬管理工作，
协助职责核对
-/
def check_f608e370159b_7 : Rule := ⟨"居（村）民委员会、业主委员会、物业服务企业", .assistance, "协助", "有关部门做好养犬管理工作"⟩
theorem rule_f608e370159b_7 (e : Evidence) :
    review check_f608e370159b_7 e = .met ↔ fulfilled check_f608e370159b_7 e :=
  met_iff check_f608e370159b_7 e
example : tests check_f608e370159b_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十三条（节选）　市、县（市）区人民政府应当支持社会力量开办居家社区养老服务机构，
支持职责核对
-/
def check_1f7058b70cb9_23 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "社会力量开办居家社区养老服务机构"⟩
theorem rule_1f7058b70cb9_23 (e : Evidence) :
    review check_1f7058b70cb9_23 e = .met ↔ fulfilled check_1f7058b70cb9_23 e :=
  met_iff check_1f7058b70cb9_23 e
example : tests check_1f7058b70cb9_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十九条（节选）　市、县（市）区人民政府应当推进特困人员供养服务机构建设。
推进职责核对
-/
def check_1f7058b70cb9_39 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推进", "特困人员供养服务机构建设"⟩
theorem rule_1f7058b70cb9_39 (e : Evidence) :
    review check_1f7058b70cb9_39 e = .met ↔ fulfilled check_1f7058b70cb9_39 e :=
  met_iff check_1f7058b70cb9_39 e
example : tests check_1f7058b70cb9_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第七条（节选）　市、县（市）区人民政府应当加大农村环境治理的财政投入。
加强工作力度核对
-/
def check_b66879de6dcf_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加大", "农村环境治理的财政投入"⟩
theorem rule_b66879de6dcf_7 (e : Evidence) :
    review check_b66879de6dcf_7 e = .met ↔ fulfilled check_b66879de6dcf_7 e :=
  met_iff check_b66879de6dcf_7 e
example : tests check_b66879de6dcf_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第八条（节选）　市、县（市）区、乡（镇）人民政府和街道办事处应当加强农村环境治理的宣传教育，
加强工作力度核对
-/
def check_b66879de6dcf_8 : Rule := ⟨"市、县（市）区、乡（镇）人民政府和街道办事处", .strengthen, "加强", "农村环境治理的宣传教育"⟩
theorem rule_b66879de6dcf_8 (e : Evidence) :
    review check_b66879de6dcf_8 e = .met ↔ fulfilled check_b66879de6dcf_8 e :=
  met_iff check_b66879de6dcf_8 e
example : tests check_b66879de6dcf_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十七条（节选）　市、县（市）区有关部门应当推进实施村内道路硬化工程，
推进职责核对
-/
def check_b66879de6dcf_37 : Rule := ⟨"市、县（市）区有关部门", .promotion, "推进", "实施村内道路硬化工程"⟩
theorem rule_b66879de6dcf_37 (e : Evidence) :
    review check_b66879de6dcf_37 e = .met ↔ fulfilled check_b66879de6dcf_37 e :=
  met_iff check_b66879de6dcf_37 e
example : tests check_b66879de6dcf_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十一条（节选）　市、县（市）区有关部门、乡(镇)人民政府和街道办事处应当组织在村庄内部道路两旁、房前屋后和村庄周边开展植树绿化活动，
组织职责核对
-/
def check_b66879de6dcf_41 : Rule := ⟨"市、县（市）区有关部门、乡(镇)人民政府和街道办事处", .coordination, "组织", "在村庄内部道路两旁、房前屋后和村庄周边开展植树绿化活动"⟩
theorem rule_b66879de6dcf_41 (e : Evidence) :
    review check_b66879de6dcf_41 e = .met ↔ fulfilled check_b66879de6dcf_41 e :=
  met_iff check_b66879de6dcf_41 e
example : tests check_b66879de6dcf_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3808b0159140_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3808b0159140_14 (e : Evidence) :
    review check_3808b0159140_14 e = .met ↔ fulfilled check_3808b0159140_14 e :=
  met_iff check_3808b0159140_14 e
example : tests check_3808b0159140_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3808b0159140_28 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3808b0159140_28 (e : Evidence) :
    review check_3808b0159140_28 e = .met ↔ fulfilled check_3808b0159140_28 e :=
  met_iff check_3808b0159140_28 e
example : tests check_3808b0159140_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会法制工作委员会应当听取各方面的意见。
听取职责核对
-/
def check_3808b0159140_33 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会法制工作委员会", .procedure, "听取", "各方面的意见"⟩
theorem rule_3808b0159140_33 (e : Evidence) :
    review check_3808b0159140_33 e = .met ↔ fulfilled check_3808b0159140_33 e :=
  met_iff check_3808b0159140_33 e
example : tests check_3808b0159140_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十二条（节选）　市、县（市）区人民政府应当推动历史文化名城保护与城市更新、土地出让、乡村振兴等工作协同实施。
推动职责核对
-/
def check_f7ea3c4dc2b8_42 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "历史文化名城保护与城市更新、土地出让、乡村振兴等工作协同实施"⟩
theorem rule_f7ea3c4dc2b8_42 (e : Evidence) :
    review check_f7ea3c4dc2b8_42 e = .met ↔ fulfilled check_f7ea3c4dc2b8_42 e :=
  met_iff check_f7ea3c4dc2b8_42 e
example : tests check_f7ea3c4dc2b8_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第四条（节选）　市、县（市）区、乡（镇）人民政府、街道办事处应当加强对反餐饮浪费工作的领导，
加强工作力度核对
-/
def check_30883d445a01_4 : Rule := ⟨"市、县（市）区、乡（镇）人民政府、街道办事处", .strengthen, "加强", "对反餐饮浪费工作的领导"⟩
theorem rule_30883d445a01_4 (e : Evidence) :
    review check_30883d445a01_4 e = .met ↔ fulfilled check_30883d445a01_4 e :=
  met_iff check_30883d445a01_4 e
example : tests check_30883d445a01_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十一条（节选）　市、县（市）区人民政府编制国土空间总体规划、详细规划以及有关专项规划、城乡社区服务体系建设规划时，应当统筹养老、托幼、医疗、文体、购物等生活设施的配置，
统筹职责核对
-/
def check_913c11d90d70_11 : Rule := ⟨"市、县（市）区人民政府编制国土空间总体规划、详细规划以及有关专项规划、城乡社区服务体系建设规划时，", .coordination, "统筹", "养老、托幼、医疗、文体、购物等生活设施的配置"⟩
theorem rule_913c11d90d70_11 (e : Evidence) :
    review check_913c11d90d70_11 e = .met ↔ fulfilled check_913c11d90d70_11 e :=
  met_iff check_913c11d90d70_11 e
example : tests check_913c11d90d70_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十九条（节选）　市、县（市）区人民政府及其有关部门应当指导社区居民委员会、村民委员会建立完善群防群治、联防联控机制，
指导职责核对
-/
def check_913c11d90d70_29 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .assistance, "指导", "社区居民委员会、村民委员会建立完善群防群治、联防联控机制"⟩
theorem rule_913c11d90d70_29 (e : Evidence) :
    review check_913c11d90d70_29 e = .met ↔ fulfilled check_913c11d90d70_29 e :=
  met_iff check_913c11d90d70_29 e
example : tests check_913c11d90d70_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十二条（节选）　社区应当加强网格化管理，
加强工作力度核对
-/
def check_913c11d90d70_32 : Rule := ⟨"社区", .strengthen, "加强", "网格化管理"⟩
theorem rule_913c11d90d70_32 (e : Evidence) :
    review check_913c11d90d70_32 e = .met ↔ fulfilled check_913c11d90d70_32 e :=
  met_iff check_913c11d90d70_32 e
example : tests check_913c11d90d70_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三条（节选）　市、县（市）、双阳区、九台区人民政府是发展城市公共汽电车客运的责任主体，应当加强对城市公共汽电车客运工作的组织领导，
加强工作力度核对
-/
def check_73c706626289_3 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府是发展城市公共汽电车客运的责任主体，", .strengthen, "加强", "对城市公共汽电车客运工作的组织领导"⟩
theorem rule_73c706626289_3 (e : Evidence) :
    review check_73c706626289_3 e = .met ↔ fulfilled check_73c706626289_3 e :=
  met_iff check_73c706626289_3 e
example : tests check_73c706626289_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十二条（节选）　市、县（市）区人民政府应当鼓励支持街道、村集体、国有企事业单位、高等学校举办公办幼儿园。
鼓励职责核对
-/
def check_d9106782bc39_12 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "支持街道、村集体、国有企事业单位、高等学校举办公办幼儿园"⟩
theorem rule_d9106782bc39_12 (e : Evidence) :
    review check_d9106782bc39_12 e = .met ↔ fulfilled check_d9106782bc39_12 e :=
  met_iff check_d9106782bc39_12 e
example : tests check_d9106782bc39_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十三条（节选）　市、县（市）区人民政府应当支持少数民族聚集地区建设少数民族幼儿园。
支持职责核对
-/
def check_d9106782bc39_13 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "少数民族聚集地区建设少数民族幼儿园"⟩
theorem rule_d9106782bc39_13 (e : Evidence) :
    review check_d9106782bc39_13 e = .met ↔ fulfilled check_d9106782bc39_13 e :=
  met_iff check_d9106782bc39_13 e
example : tests check_d9106782bc39_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十七条（节选）　监护人应当支持儿童接受学前教育，
支持职责核对
-/
def check_d9106782bc39_37 : Rule := ⟨"监护人", .assistance, "支持", "儿童接受学前教育"⟩
theorem rule_d9106782bc39_37 (e : Evidence) :
    review check_d9106782bc39_37 e = .met ↔ fulfilled check_d9106782bc39_37 e :=
  met_iff check_d9106782bc39_37 e
example : tests check_d9106782bc39_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十条（节选）　市、县（市）区人民政府及其有关部门、乡（镇）人民政府、街道办事处应当加强安全生产有关法律、法规的宣传教育，
加强工作力度核对
-/
def check_df78ac8642fc_10 : Rule := ⟨"市、县（市）区人民政府及其有关部门、乡（镇）人民政府、街道办事处", .strengthen, "加强", "安全生产有关法律、法规的宣传教育"⟩
theorem rule_df78ac8642fc_10 (e : Evidence) :
    review check_df78ac8642fc_10 e = .met ↔ fulfilled check_df78ac8642fc_10 e :=
  met_iff check_df78ac8642fc_10 e
example : tests check_df78ac8642fc_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十三条（节选）　市、县（市）、区人民政府应当组织有关部门做好少数民族特需用品的生产和供应工作。
组织职责核对
-/
def check_0f14257b68c7_33 : Rule := ⟨"市、县（市）、区人民政府", .coordination, "组织", "有关部门做好少数民族特需用品的生产和供应工作"⟩
theorem rule_0f14257b68c7_33 (e : Evidence) :
    review check_0f14257b68c7_33 e = .met ↔ fulfilled check_0f14257b68c7_33 e :=
  met_iff check_0f14257b68c7_33 e
example : tests check_0f14257b68c7_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十六条（节选）　市、县（市）区人民政府应当引导金融机构开发符合旅游业特点的信贷产品和模式，
引导职责核对
-/
def check_a355a167776d_16 : Rule := ⟨"市、县（市）区人民政府", .promotion, "引导", "金融机构开发符合旅游业特点的信贷产品和模式"⟩
theorem rule_a355a167776d_16 (e : Evidence) :
    review check_a355a167776d_16 e = .met ↔ fulfilled check_a355a167776d_16 e :=
  met_iff check_a355a167776d_16 e
example : tests check_a355a167776d_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十五条（节选）　市、县（市）区人民政府应当促进数字经济与冰雪经济的深度融合，
促进职责核对
-/
def check_a355a167776d_25 : Rule := ⟨"市、县（市）区人民政府", .promotion, "促进", "数字经济与冰雪经济的深度融合"⟩
theorem rule_a355a167776d_25 (e : Evidence) :
    review check_a355a167776d_25 e = .met ↔ fulfilled check_a355a167776d_25 e :=
  met_iff check_a355a167776d_25 e
example : tests check_a355a167776d_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十八条（节选）　市、县（市）区人民政府应当推动建设乡村冰雪旅游示范区，
推动职责核对
-/
def check_a355a167776d_28 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "建设乡村冰雪旅游示范区"⟩
theorem rule_a355a167776d_28 (e : Evidence) :
    review check_a355a167776d_28 e = .met ↔ fulfilled check_a355a167776d_28 e :=
  met_iff check_a355a167776d_28 e
example : tests check_a355a167776d_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十三条（节选）　市、县（市）区人民政府应当鼓励开发生产工艺流程展示、工业文化体验等工业旅游产品，
鼓励职责核对
-/
def check_a355a167776d_33 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "开发生产工艺流程展示、工业文化体验等工业旅游产品"⟩
theorem rule_a355a167776d_33 (e : Evidence) :
    review check_a355a167776d_33 e = .met ↔ fulfilled check_a355a167776d_33 e :=
  met_iff check_a355a167776d_33 e
example : tests check_a355a167776d_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十七条（节选）　市、县（市）区人民政府应当鼓励景区根据自身特点，
鼓励职责核对
-/
def check_a355a167776d_37 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "景区根据自身特点"⟩
theorem rule_a355a167776d_37 (e : Evidence) :
    review check_a355a167776d_37 e = .met ↔ fulfilled check_a355a167776d_37 e :=
  met_iff check_a355a167776d_37 e
example : tests check_a355a167776d_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第八条（节选）　市、县（市）区人民政府，有关部门和单位应当鼓励和支持气象灾害防御科学技术的研究和推广应用，
鼓励支持职责核对
-/
def check_496f77c7568f_8 : Rule := ⟨"市、县（市）区人民政府，有关部门和单位", .combined, "鼓励和支持", "气象灾害防御科学技术的研究和推广应用"⟩
theorem rule_496f77c7568f_8 (e : Evidence) :
    review check_496f77c7568f_8 e = .met ↔ fulfilled check_496f77c7568f_8 e :=
  met_iff check_496f77c7568f_8 e
example : tests check_496f77c7568f_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十七条（节选）　市、县（市）区人民政府应当组织有关部门加强对气象灾害防御重点单位的监督检查。
组织职责核对
-/
def check_496f77c7568f_17 : Rule := ⟨"市、县（市）区人民政府", .coordination, "组织", "有关部门加强对气象灾害防御重点单位的监督检查"⟩
theorem rule_496f77c7568f_17 (e : Evidence) :
    review check_496f77c7568f_17 e = .met ↔ fulfilled check_496f77c7568f_17 e :=
  met_iff check_496f77c7568f_17 e
example : tests check_496f77c7568f_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十四条（节选）　市、县（市）区气象主管机构及其所属的气象台站应当加强对灾害性天气的研究，
加强工作力度核对
-/
def check_496f77c7568f_34 : Rule := ⟨"市、县（市）区气象主管机构及其所属的气象台站", .strengthen, "加强", "对灾害性天气的研究"⟩
theorem rule_496f77c7568f_34 (e : Evidence) :
    review check_496f77c7568f_34 e = .met ↔ fulfilled check_496f77c7568f_34 e :=
  met_iff check_496f77c7568f_34 e
example : tests check_496f77c7568f_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十二条（节选）　气象灾害应急预案启动后，市、县（市）区气象主管机构应当组织所属的气象台站加强对气象灾害的监测和评估，
组织职责核对
-/
def check_496f77c7568f_42 : Rule := ⟨"气象灾害应急预案启动后，市、县（市）区气象主管机构", .coordination, "组织", "所属的气象台站加强对气象灾害的监测和评估"⟩
theorem rule_496f77c7568f_42 (e : Evidence) :
    review check_496f77c7568f_42 e = .met ↔ fulfilled check_496f77c7568f_42 e :=
  met_iff check_496f77c7568f_42 e
example : tests check_496f77c7568f_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十四条（节选）　价格主管部门确定和调整管道燃气销售价格，应当征求管道燃气用户、管道燃气经营企业和有关方面的意见；
征求职责核对
-/
def check_efdbfeede6b7_24 : Rule := ⟨"价格主管部门确定和调整管道燃气销售价格，", .procedure, "征求", "管道燃气用户、管道燃气经营企业和有关方面的意见"⟩
theorem rule_efdbfeede6b7_24 (e : Evidence) :
    review check_efdbfeede6b7_24 e = .met ↔ fulfilled check_efdbfeede6b7_24 e :=
  met_iff check_efdbfeede6b7_24 e
example : tests check_efdbfeede6b7_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第七条（节选）　特种设备监管部门和电梯生产、经营、维护保养、使用管理单位以及新闻媒体应当加强电梯安全和文明乘用电梯的教育宣传，
加强工作力度核对
-/
def check_e17ad2032e30_7 : Rule := ⟨"特种设备监管部门和电梯生产、经营、维护保养、使用管理单位以及新闻媒体", .strengthen, "加强", "电梯安全和文明乘用电梯的教育宣传"⟩
theorem rule_e17ad2032e30_7 (e : Evidence) :
    review check_e17ad2032e30_7 e = .met ↔ fulfilled check_e17ad2032e30_7 e :=
  met_iff check_e17ad2032e30_7 e
example : tests check_e17ad2032e30_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十六条（节选）　急救中心应当加强院前医疗急救人员队伍建设，
加强工作力度核对
-/
def check_ce4d30c74586_16 : Rule := ⟨"急救中心", .strengthen, "加强", "院前医疗急救人员队伍建设"⟩
theorem rule_ce4d30c74586_16 (e : Evidence) :
    review check_ce4d30c74586_16 e = .met ↔ fulfilled check_ce4d30c74586_16 e :=
  met_iff check_ce4d30c74586_16 e
example : tests check_ce4d30c74586_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十三条（节选）　市、县（市）区人民政府应当支持高等学校建设世界一流大学和世界一流学科，
支持职责核对
-/
def check_61cff7ee9619_13 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "高等学校建设世界一流大学和世界一流学科"⟩
theorem rule_61cff7ee9619_13 (e : Evidence) :
    review check_61cff7ee9619_13 e = .met ↔ fulfilled check_61cff7ee9619_13 e :=
  met_iff check_61cff7ee9619_13 e
example : tests check_61cff7ee9619_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十九条（节选）　市、县（市）区人民政府应当支持企业、高等学校、研究开发机构和个人投资建设概念验证中心，
支持职责核对
-/
def check_61cff7ee9619_29 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "企业、高等学校、研究开发机构和个人投资建设概念验证中心"⟩
theorem rule_61cff7ee9619_29 (e : Evidence) :
    review check_61cff7ee9619_29 e = .met ↔ fulfilled check_61cff7ee9619_29 e :=
  met_iff check_61cff7ee9619_29 e
example : tests check_61cff7ee9619_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十二条（节选）　市、县（市）区人民政府应当支持科技类社会组织建设。
支持职责核对
-/
def check_61cff7ee9619_32 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "科技类社会组织建设"⟩
theorem rule_61cff7ee9619_32 (e : Evidence) :
    review check_61cff7ee9619_32 e = .met ↔ fulfilled check_61cff7ee9619_32 e :=
  met_iff check_61cff7ee9619_32 e
example : tests check_61cff7ee9619_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十四条（节选）　市、县（市）区人民政府应当支持综合性科技成果转化服务平台建设，
支持职责核对
-/
def check_61cff7ee9619_34 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "综合性科技成果转化服务平台建设"⟩
theorem rule_61cff7ee9619_34 (e : Evidence) :
    review check_61cff7ee9619_34 e = .met ↔ fulfilled check_61cff7ee9619_34 e :=
  met_iff check_61cff7ee9619_34 e
example : tests check_61cff7ee9619_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十七条（节选）　市、县（市）区人民政府及其有关部门确定科学技术计划项目，应当鼓励企业平等竞争和参与实施；
鼓励职责核对
-/
def check_61cff7ee9619_37 : Rule := ⟨"市、县（市）区人民政府及其有关部门确定科学技术计划项目，", .promotion, "鼓励", "企业平等竞争和参与实施"⟩
theorem rule_61cff7ee9619_37 (e : Evidence) :
    review check_61cff7ee9619_37 e = .met ↔ fulfilled check_61cff7ee9619_37 e :=
  met_iff check_61cff7ee9619_37 e
example : tests check_61cff7ee9619_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十四条（节选）　市、县（市）区人民政府应当鼓励企业、高等学校、研究开发机构、科技研发团队、项目组设立科技助理，
鼓励职责核对
-/
def check_61cff7ee9619_54 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "企业、高等学校、研究开发机构、科技研发团队、项目组设立科技助理"⟩
theorem rule_61cff7ee9619_54 (e : Evidence) :
    review check_61cff7ee9619_54 e = .met ↔ fulfilled check_61cff7ee9619_54 e :=
  met_iff check_61cff7ee9619_54 e
example : tests check_61cff7ee9619_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十五条（节选）　市、县（市）区人民政府应当推动利用大数据、区块链、人工智能等手段，
推动职责核对
-/
def check_61cff7ee9619_65 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推动", "利用大数据、区块链、人工智能等手段"⟩
theorem rule_61cff7ee9619_65 (e : Evidence) :
    review check_61cff7ee9619_65 e = .met ↔ fulfilled check_61cff7ee9619_65 e :=
  met_iff check_61cff7ee9619_65 e
example : tests check_61cff7ee9619_65 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十一条（节选）　市、县（市）区人民政府应当鼓励科技人才自由探索、勇于承担风险，
鼓励职责核对
-/
def check_61cff7ee9619_71 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "科技人才自由探索、勇于承担风险"⟩
theorem rule_61cff7ee9619_71 (e : Evidence) :
    review check_61cff7ee9619_71 e = .met ↔ fulfilled check_61cff7ee9619_71 e :=
  met_iff check_61cff7ee9619_71 e
example : tests check_61cff7ee9619_71 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十八条（节选）　社区居民委员会、村民委员会应当协助所在地人民政府及其有关部门进行入户调查随访、开展社区心理健康指导、精神卫生知识宣传教育活动，
协助职责核对
-/
def check_8107e6000256_18 : Rule := ⟨"社区居民委员会、村民委员会", .assistance, "协助", "所在地人民政府及其有关部门进行入户调查随访、开展社区心理健康指导、精神卫生知识宣传教育活动"⟩
theorem rule_8107e6000256_18 (e : Evidence) :
    review check_8107e6000256_18 e = .met ↔ fulfilled check_8107e6000256_18 e :=
  met_iff check_8107e6000256_18 e
example : tests check_8107e6000256_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十四条（节选）　市、县（市）区人民政府统计机构和有关部门，乡(镇)人民政府、街道办事处应当加强统计信息管理，
加强工作力度核对
-/
def check_b878de13e74a_34 : Rule := ⟨"市、县（市）区人民政府统计机构和有关部门，乡(镇)人民政府、街道办事处", .strengthen, "加强", "统计信息管理"⟩
theorem rule_b878de13e74a_34 (e : Evidence) :
    review check_b878de13e74a_34 e = .met ↔ fulfilled check_b878de13e74a_34 e :=
  met_iff check_b878de13e74a_34 e
example : tests check_b878de13e74a_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十五条（节选）　计划用水户应当加强节约用水管理，
加强工作力度核对
-/
def check_3cc866b87cd9_25 : Rule := ⟨"计划用水户", .strengthen, "加强", "节约用水管理"⟩
theorem rule_3cc866b87cd9_25 (e : Evidence) :
    review check_3cc866b87cd9_25 e = .met ↔ fulfilled check_3cc866b87cd9_25 e :=
  met_iff check_3cc866b87cd9_25 e
example : tests check_3cc866b87cd9_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第五条（节选）　市、县（市）、区人民政府应当鼓励、支持节能科学技术研究、开发和推广，
鼓励支持职责核对
-/
def check_a3affde58831_5 : Rule := ⟨"市、县（市）、区人民政府", .combined, "鼓励、支持", "节能科学技术研究、开发和推广"⟩
theorem rule_a3affde58831_5 (e : Evidence) :
    review check_a3affde58831_5 e = .met ↔ fulfilled check_a3affde58831_5 e :=
  met_iff check_a3affde58831_5 e
example : tests check_a3affde58831_5 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十八条（节选）　生产用能产品的单位和个人，应当加强产品设计和开发工作，
加强工作力度核对
-/
def check_a3affde58831_18 : Rule := ⟨"生产用能产品的单位和个人，", .strengthen, "加强", "产品设计和开发工作"⟩
theorem rule_a3affde58831_18 (e : Evidence) :
    review check_a3affde58831_18 e = .met ↔ fulfilled check_a3affde58831_18 e :=
  met_iff check_a3affde58831_18 e
example : tests check_a3affde58831_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十六条（节选）　街道办事处应当配合县（市）区人民政府有关部门健全辖区教育和卫生服务体系，
配合职责核对
-/
def check_f05c7bb461dc_16 : Rule := ⟨"街道办事处", .assistance, "配合", "县（市）区人民政府有关部门健全辖区教育和卫生服务体系"⟩
theorem rule_f05c7bb461dc_16 (e : Evidence) :
    review check_f05c7bb461dc_16 e = .met ↔ fulfilled check_f05c7bb461dc_16 e :=
  met_iff check_f05c7bb461dc_16 e
example : tests check_f05c7bb461dc_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十八条（节选）　街道办事处应当配合做好公共法律服务工作，
配合职责核对
-/
def check_f05c7bb461dc_18 : Rule := ⟨"街道办事处", .assistance, "配合", "做好公共法律服务工作"⟩
theorem rule_f05c7bb461dc_18 (e : Evidence) :
    review check_f05c7bb461dc_18 e = .met ↔ fulfilled check_f05c7bb461dc_18 e :=
  met_iff check_f05c7bb461dc_18 e
example : tests check_f05c7bb461dc_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十一条（节选）　街道办事处应当鼓励、支持居民和辖区单位开展志愿服务活动，
鼓励支持职责核对
-/
def check_f05c7bb461dc_21 : Rule := ⟨"街道办事处", .combined, "鼓励、支持", "居民和辖区单位开展志愿服务活动"⟩
theorem rule_f05c7bb461dc_21 (e : Evidence) :
    review check_f05c7bb461dc_21 e = .met ↔ fulfilled check_f05c7bb461dc_21 e :=
  met_iff check_f05c7bb461dc_21 e
example : tests check_f05c7bb461dc_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十三条（节选）　县（市）区人民政府、街道办事处应当推进城市管理精细化、标准化、规范化建设，
推进职责核对
-/
def check_f05c7bb461dc_23 : Rule := ⟨"县（市）区人民政府、街道办事处", .promotion, "推进", "城市管理精细化、标准化、规范化建设"⟩
theorem rule_f05c7bb461dc_23 (e : Evidence) :
    review check_f05c7bb461dc_23 e = .met ↔ fulfilled check_f05c7bb461dc_23 e :=
  met_iff check_f05c7bb461dc_23 e
example : tests check_f05c7bb461dc_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十九条（节选）　市、县（市）区人民政府应当加大典型选树培育力度，
加强工作力度核对
-/
def check_f05c7bb461dc_29 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加大", "典型选树培育力度"⟩
theorem rule_f05c7bb461dc_29 (e : Evidence) :
    review check_f05c7bb461dc_29 e = .met ↔ fulfilled check_f05c7bb461dc_29 e :=
  met_iff check_f05c7bb461dc_29 e
example : tests check_f05c7bb461dc_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十三条（节选）　街道办事处应当促进精神文明建设，
促进职责核对
-/
def check_f05c7bb461dc_33 : Rule := ⟨"街道办事处", .promotion, "促进", "精神文明建设"⟩
theorem rule_f05c7bb461dc_33 (e : Evidence) :
    review check_f05c7bb461dc_33 e = .met ↔ fulfilled check_f05c7bb461dc_33 e :=
  met_iff check_f05c7bb461dc_33 e
example : tests check_f05c7bb461dc_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十七条（节选）　街道办事处应当指导社区居民委员会预防、排查、化解发生在社区的矛盾纠纷，
指导职责核对
-/
def check_f05c7bb461dc_37 : Rule := ⟨"街道办事处", .assistance, "指导", "社区居民委员会预防、排查、化解发生在社区的矛盾纠纷"⟩
theorem rule_f05c7bb461dc_37 (e : Evidence) :
    review check_f05c7bb461dc_37 e = .met ↔ fulfilled check_f05c7bb461dc_37 e :=
  met_iff check_f05c7bb461dc_37 e
example : tests check_f05c7bb461dc_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十条（节选）　市、县（市）区人民政府及其有关部门对涉及街道的重大决策、重大规划和重大事项，应当听取街道办事处的意见和建议，
听取职责核对
-/
def check_f05c7bb461dc_40 : Rule := ⟨"市、县（市）区人民政府及其有关部门对涉及街道的重大决策、重大规划和重大事项，", .procedure, "听取", "街道办事处的意见和建议"⟩
theorem rule_f05c7bb461dc_40 (e : Evidence) :
    review check_f05c7bb461dc_40 e = .met ↔ fulfilled check_f05c7bb461dc_40 e :=
  met_iff check_f05c7bb461dc_40 e
example : tests check_f05c7bb461dc_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十五条（节选）　流域畜禽散养密集区所在地乡（镇）人民政府和街道办事处应当组织对畜禽粪便污水进行分户收集、集中处理利用，
组织职责核对
-/
def check_a5f58f2ad871_15 : Rule := ⟨"流域畜禽散养密集区所在地乡（镇）人民政府和街道办事处", .coordination, "组织", "对畜禽粪便污水进行分户收集、集中处理利用"⟩
theorem rule_a5f58f2ad871_15 (e : Evidence) :
    review check_a5f58f2ad871_15 e = .met ↔ fulfilled check_a5f58f2ad871_15 e :=
  met_iff check_a5f58f2ad871_15 e
example : tests check_a5f58f2ad871_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第九条（节选）　市、县（市）区、乡（镇）人民政府、街道办事处应当鼓励和支持社会组织开展家庭暴力预防工作，
鼓励支持职责核对
-/
def check_b285b05dbf89_9 : Rule := ⟨"市、县（市）区、乡（镇）人民政府、街道办事处", .combined, "鼓励和支持", "社会组织开展家庭暴力预防工作"⟩
theorem rule_b285b05dbf89_9 (e : Evidence) :
    review check_b285b05dbf89_9 e = .met ↔ fulfilled check_b285b05dbf89_9 e :=
  met_iff check_b285b05dbf89_9 e
example : tests check_b285b05dbf89_9 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第八条（节选）　市、县（市）区人民政府及有关部门应当鼓励应用先进科学技术保护饮用水水源，
鼓励职责核对
-/
def check_5c11ad1a5271_8 : Rule := ⟨"市、县（市）区人民政府及有关部门", .promotion, "鼓励", "应用先进科学技术保护饮用水水源"⟩
theorem rule_5c11ad1a5271_8 (e : Evidence) :
    review check_5c11ad1a5271_8 e = .met ↔ fulfilled check_5c11ad1a5271_8 e :=
  met_iff check_5c11ad1a5271_8 e
example : tests check_5c11ad1a5271_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十一条（节选）　在二级保护区内，县（市）区人民政府及其有关部门应当组织开展科学种植和污染防治，
组织开展职责核对
-/
def check_5c11ad1a5271_21 : Rule := ⟨"在二级保护区内，县（市）区人民政府及其有关部门", .combined, "组织开展", "科学种植和污染防治"⟩
theorem rule_5c11ad1a5271_21 (e : Evidence) :
    review check_5c11ad1a5271_21 e = .met ↔ fulfilled check_5c11ad1a5271_21 e :=
  met_iff check_5c11ad1a5271_21 e
example : tests check_5c11ad1a5271_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十二条（节选）　汽开区管委会应当加强职业介绍、职业培训和再就业服务工作，
加强工作力度核对
-/
def check_9a4f77c01dfc_12 : Rule := ⟨"汽开区管委会", .strengthen, "加强", "职业介绍、职业培训和再就业服务工作"⟩
theorem rule_9a4f77c01dfc_12 (e : Evidence) :
    review check_9a4f77c01dfc_12 e = .met ↔ fulfilled check_9a4f77c01dfc_12 e :=
  met_iff check_9a4f77c01dfc_12 e
example : tests check_9a4f77c01dfc_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
