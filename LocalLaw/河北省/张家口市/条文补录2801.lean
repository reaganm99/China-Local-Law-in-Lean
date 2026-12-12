import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第四条（节选）　乡级人民政府、街道办事处应当配合有关部门做好地下水管理和监督工作。
配合职责核对
-/
def check_cbef9b900c60_4 : Rule := ⟨"乡级人民政府、街道办事处", .assistance, "配合", "有关部门做好地下水管理和监督工作"⟩
theorem rule_cbef9b900c60_4 (e : Evidence) :
    review check_cbef9b900c60_4 e = .met ↔ fulfilled check_cbef9b900c60_4 e :=
  met_iff check_cbef9b900c60_4 e
example : tests check_cbef9b900c60_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十七条（节选）　市、县级人民政府应当加大再生水、雨水资源利用力度，
加强工作力度核对
-/
def check_cbef9b900c60_17 : Rule := ⟨"市、县级人民政府", .strengthen, "加大", "再生水、雨水资源利用力度"⟩
theorem rule_cbef9b900c60_17 (e : Evidence) :
    review check_cbef9b900c60_17 e = .met ↔ fulfilled check_cbef9b900c60_17 e :=
  met_iff check_cbef9b900c60_17 e
example : tests check_cbef9b900c60_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第七条（节选）　村民委员会、居民委员会应当引导生产经营单位成立安全生产互查自律组织，
引导职责核对
-/
def check_6bddf5aebdfd_7 : Rule := ⟨"村民委员会、居民委员会", .promotion, "引导", "生产经营单位成立安全生产互查自律组织"⟩
theorem rule_6bddf5aebdfd_7 (e : Evidence) :
    review check_6bddf5aebdfd_7 e = .met ↔ fulfilled check_6bddf5aebdfd_7 e :=
  met_iff check_6bddf5aebdfd_7 e
example : tests check_6bddf5aebdfd_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十六条（节选）　市、县级人民政府应当统筹推进安全生产数字化建设，
统筹推进职责核对
-/
def check_6bddf5aebdfd_36 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "安全生产数字化建设"⟩
theorem rule_6bddf5aebdfd_36 (e : Evidence) :
    review check_6bddf5aebdfd_36 e = .met ↔ fulfilled check_6bddf5aebdfd_36 e :=
  met_iff check_6bddf5aebdfd_36 e
example : tests check_6bddf5aebdfd_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第四条（节选）　官厅水库湿地范围内的乡（镇）人民政府及所辖村民委员会应当配合有关部门做好本辖区内湿地保护工作。
配合职责核对
-/
def check_9c9a72f5d49e_4 : Rule := ⟨"官厅水库湿地范围内的乡（镇）人民政府及所辖村民委员会", .assistance, "配合", "有关部门做好本辖区内湿地保护工作"⟩
theorem rule_9c9a72f5d49e_4 (e : Evidence) :
    review check_9c9a72f5d49e_4 e = .met ↔ fulfilled check_9c9a72f5d49e_4 e :=
  met_iff check_9c9a72f5d49e_4 e
example : tests check_9c9a72f5d49e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第十六条（节选）　快递企业与第三方公司签订合同开展寄递业务的，应当加强对第三方人员的培训，
加强工作力度核对
-/
def check_8b7e3df0e11c_16 : Rule := ⟨"快递企业与第三方公司签订合同开展寄递业务的，", .strengthen, "加强", "对第三方人员的培训"⟩
theorem rule_8b7e3df0e11c_16 (e : Evidence) :
    review check_8b7e3df0e11c_16 e = .met ↔ fulfilled check_8b7e3df0e11c_16 e :=
  met_iff check_8b7e3df0e11c_16 e
example : tests check_8b7e3df0e11c_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十条（节选）　在商业中心、学校、医院、交通枢纽等人口密集区域，应当加强停车场规划布点。
加强工作力度核对
-/
def check_7ffe1730425c_10 : Rule := ⟨"在商业中心、学校、医院、交通枢纽等人口密集区域，", .strengthen, "加强", "停车场规划布点"⟩
theorem rule_7ffe1730425c_10 (e : Evidence) :
    review check_7ffe1730425c_10 e = .met ↔ fulfilled check_7ffe1730425c_10 e :=
  met_iff check_7ffe1730425c_10 e
example : tests check_7ffe1730425c_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十九条（节选）　市、县（区）人民政府应当组织有关部门对停车场的规划、建设、使用和管理情况进行监督检查。
组织职责核对
-/
def check_7ffe1730425c_29 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门对停车场的规划、建设、使用和管理情况进行监督检查"⟩
theorem rule_7ffe1730425c_29 (e : Evidence) :
    review check_7ffe1730425c_29 e = .met ↔ fulfilled check_7ffe1730425c_29 e :=
  met_iff check_7ffe1730425c_29 e
example : tests check_7ffe1730425c_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十五条（节选）　市、县级人民政府及其有关部门应当统筹考虑本地风能可利用规模，
统筹职责核对
-/
def check_cdee6ecf3ff7_15 : Rule := ⟨"市、县级人民政府及其有关部门", .coordination, "统筹", "考虑本地风能可利用规模"⟩
theorem rule_cdee6ecf3ff7_15 (e : Evidence) :
    review check_cdee6ecf3ff7_15 e = .met ↔ fulfilled check_cdee6ecf3ff7_15 e :=
  met_iff check_cdee6ecf3ff7_15 e
example : tests check_cdee6ecf3ff7_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十三条（节选）　市、县级人民政府应当加强对防洪工作的统一领导，
加强工作力度核对
-/
def check_2d43a677dec4_13 : Rule := ⟨"市、县级人民政府", .strengthen, "加强", "对防洪工作的统一领导"⟩
theorem rule_2d43a677dec4_13 (e : Evidence) :
    review check_2d43a677dec4_13 e = .met ↔ fulfilled check_2d43a677dec4_13 e :=
  met_iff check_2d43a677dec4_13 e
example : tests check_2d43a677dec4_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第三十条（节选）　市、县级人民政府及其有关部门，街道办事处，居民委员会（社区）以及企业事业单位、基层群众组织和各类媒体应当加强生活垃圾分类的宣传教育，
加强工作力度核对
-/
def check_1f51a4a674b7_30 : Rule := ⟨"市、县级人民政府及其有关部门，街道办事处，居民委员会（社区）以及企业事业单位、基层群众组织和各类媒体", .strengthen, "加强", "生活垃圾分类的宣传教育"⟩
theorem rule_1f51a4a674b7_30 (e : Evidence) :
    review check_1f51a4a674b7_30 e = .met ↔ fulfilled check_1f51a4a674b7_30 e :=
  met_iff check_1f51a4a674b7_30 e
example : tests check_1f51a4a674b7_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
