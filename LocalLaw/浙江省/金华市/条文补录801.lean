import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第五条（节选）　农业农村主管部门负责金华两头乌产业发展的组织协调、技术指导和监督管理。
直接负责事项
-/
def check_97f0a9cbc776_5 : Rule := ⟨.direct, "农业农村主管部门", "金华两头乌产业发展的组织协调、技术指导和监督管理"⟩
theorem rule_97f0a9cbc776_5 (x : Record) :
    assess check_97f0a9cbc776_5 x = .missing ↔
      x.inScope check_97f0a9cbc776_5.office check_97f0a9cbc776_5.matter = .yes ∧
      allocation check_97f0a9cbc776_5 x = .yes ∧ x.performed check_97f0a9cbc776_5.office check_97f0a9cbc776_5.matter = .no :=
  missing_iff _ _
example : tests check_97f0a9cbc776_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第四条（节选）　市林业主管部门负责金华双龙风景名胜区的监督管理工作。
直接负责事项
-/
def check_acbe2022b5f8_4 : Rule := ⟨.direct, "市林业主管部门", "金华双龙风景名胜区的监督管理工作"⟩
theorem rule_acbe2022b5f8_4 (x : Record) :
    assess check_acbe2022b5f8_4 x = .missing ↔
      x.inScope check_acbe2022b5f8_4.office check_acbe2022b5f8_4.matter = .yes ∧
      allocation check_acbe2022b5f8_4 x = .yes ∧ x.performed check_acbe2022b5f8_4.office check_acbe2022b5f8_4.matter = .no :=
  missing_iff _ _
example : tests check_acbe2022b5f8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第五条（节选）　自然资源和规划、农业农村、文化（文物）旅游、财政、消防救援等其他有关部门按照各自职责做好传统村落保护工作。
职责分工事项
-/
def check_caf39de3900f_5 : Rule := ⟨.allocated, "自然资源和规划、农业农村、文化（文物）旅游、财政、消防救援等其他有关部门", "做好传统村落保护工作"⟩
theorem rule_caf39de3900f_5 (x : Record) :
    assess check_caf39de3900f_5 x = .missing ↔
      x.inScope check_caf39de3900f_5.office check_caf39de3900f_5.matter = .yes ∧
      allocation check_caf39de3900f_5 x = .yes ∧ x.performed check_caf39de3900f_5.office check_caf39de3900f_5.matter = .no :=
  missing_iff _ _
example : tests check_caf39de3900f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十九条（节选）　综合行政执法部门负责收容和处理流浪、被弃养的犬只以及被没收的犬只。
直接负责事项
-/
def check_4b009fa80391_19 : Rule := ⟨.direct, "综合行政执法部门", "收容和处理流浪、被弃养的犬只以及被没收的犬只"⟩
theorem rule_4b009fa80391_19 (x : Record) :
    assess check_4b009fa80391_19 x = .missing ↔
      x.inScope check_4b009fa80391_19.office check_4b009fa80391_19.matter = .yes ∧
      allocation check_4b009fa80391_19 x = .yes ∧ x.performed check_4b009fa80391_19.office check_4b009fa80391_19.matter = .no :=
  missing_iff _ _
example : tests check_4b009fa80391_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第五条（节选）　农业行政主管部门负责对农村生活垃圾进行肥料化处理的技术指导和对肥料化处理成果使用的协调推广。
直接负责事项
-/
def check_d597e9f794cd_5 : Rule := ⟨.direct, "农业行政主管部门", "对农村生活垃圾进行肥料化处理的技术指导和对肥料化处理成果使用的协调推广"⟩
theorem rule_d597e9f794cd_5 (x : Record) :
    assess check_d597e9f794cd_5 x = .missing ↔
      x.inScope check_d597e9f794cd_5.office check_d597e9f794cd_5.matter = .yes ∧
      allocation check_d597e9f794cd_5 x = .yes ∧ x.performed check_d597e9f794cd_5.office check_d597e9f794cd_5.matter = .no :=
  missing_iff _ _
example : tests check_d597e9f794cd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第三条（节选）　市、县（市、区）市容环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_51bfe6fd98bd_3 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_51bfe6fd98bd_3 (x : Record) :
    assess check_51bfe6fd98bd_3 x = .missing ↔
      x.inScope check_51bfe6fd98bd_3.office check_51bfe6fd98bd_3.matter = .yes ∧
      allocation check_51bfe6fd98bd_3 x = .yes ∧ x.performed check_51bfe6fd98bd_3.office check_51bfe6fd98bd_3.matter = .no :=
  missing_iff _ _
example : tests check_51bfe6fd98bd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第五条（节选）　城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_76c62f684cd1_5 : Rule := ⟨.direct, "城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_76c62f684cd1_5 (x : Record) :
    assess check_76c62f684cd1_5 x = .missing ↔
      x.inScope check_76c62f684cd1_5.office check_76c62f684cd1_5.matter = .yes ∧
      allocation check_76c62f684cd1_5 x = .yes ∧ x.performed check_76c62f684cd1_5.office check_76c62f684cd1_5.matter = .no :=
  missing_iff _ _
example : tests check_76c62f684cd1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第六条（节选）　文化旅游主管部门负责婺剧的保护、传承、发展等工作。
直接负责事项
-/
def check_cf9ac6fcf076_6 : Rule := ⟨.direct, "文化旅游主管部门", "婺剧的保护、传承、发展等工作"⟩
theorem rule_cf9ac6fcf076_6 (x : Record) :
    assess check_cf9ac6fcf076_6 x = .missing ↔
      x.inScope check_cf9ac6fcf076_6.office check_cf9ac6fcf076_6.matter = .yes ∧
      allocation check_cf9ac6fcf076_6 x = .yes ∧ x.performed check_cf9ac6fcf076_6.office check_cf9ac6fcf076_6.matter = .no :=
  missing_iff _ _
example : tests check_cf9ac6fcf076_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第五条（节选）　卫生健康部门负责居家老年人医疗卫生、健康护理等管理工作。
直接负责事项
-/
def check_1c4d12b4644d_5 : Rule := ⟨.direct, "卫生健康部门", "居家老年人医疗卫生、健康护理等管理工作"⟩
theorem rule_1c4d12b4644d_5 (x : Record) :
    assess check_1c4d12b4644d_5 x = .missing ↔
      x.inScope check_1c4d12b4644d_5.office check_1c4d12b4644d_5.matter = .yes ∧
      allocation check_1c4d12b4644d_5 x = .yes ∧ x.performed check_1c4d12b4644d_5.office check_1c4d12b4644d_5.matter = .no :=
  missing_iff _ _
example : tests check_1c4d12b4644d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第五条（节选）　发展改革部门负责将海绵城市建设要求纳入项目立项的审批、核准和备案管理。
直接负责事项
-/
def check_bc4afa78558e_5 : Rule := ⟨.direct, "发展改革部门", "将海绵城市建设要求纳入项目立项的审批、核准和备案管理"⟩
theorem rule_bc4afa78558e_5 (x : Record) :
    assess check_bc4afa78558e_5 x = .missing ↔
      x.inScope check_bc4afa78558e_5.office check_bc4afa78558e_5.matter = .yes ∧
      allocation check_bc4afa78558e_5 x = .yes ∧ x.performed check_bc4afa78558e_5.office check_bc4afa78558e_5.matter = .no :=
  missing_iff _ _
example : tests check_bc4afa78558e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第五条（节选）　农业农村部门负责生猪养殖、屠宰环节质量安全的监督管理。
直接负责事项
-/
def check_35b2ebe6b803_5 : Rule := ⟨.direct, "农业农村部门", "生猪养殖、屠宰环节质量安全的监督管理"⟩
theorem rule_35b2ebe6b803_5 (x : Record) :
    assess check_35b2ebe6b803_5 x = .missing ↔
      x.inScope check_35b2ebe6b803_5.office check_35b2ebe6b803_5.matter = .yes ∧
      allocation check_35b2ebe6b803_5 x = .yes ∧ x.performed check_35b2ebe6b803_5.office check_35b2ebe6b803_5.matter = .no :=
  missing_iff _ _
example : tests check_35b2ebe6b803_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责对本行政区域内电梯安全实施监督管理。
直接负责事项
-/
def check_d935fa7b2b65_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "对本行政区域内电梯安全实施监督管理"⟩
theorem rule_d935fa7b2b65_4 (x : Record) :
    assess check_d935fa7b2b65_4 x = .missing ↔
      x.inScope check_d935fa7b2b65_4.office check_d935fa7b2b65_4.matter = .yes ∧
      allocation check_d935fa7b2b65_4 x = .yes ∧ x.performed check_d935fa7b2b65_4.office check_d935fa7b2b65_4.matter = .no :=
  missing_iff _ _
example : tests check_d935fa7b2b65_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第七条（节选）　党史研究机构负责红色资源的理论研究、史实认定。
直接负责事项
-/
def check_c75a32c3a4b7_7 : Rule := ⟨.direct, "党史研究机构", "红色资源的理论研究、史实认定"⟩
theorem rule_c75a32c3a4b7_7 (x : Record) :
    assess check_c75a32c3a4b7_7 x = .missing ↔
      x.inScope check_c75a32c3a4b7_7.office check_c75a32c3a4b7_7.matter = .yes ∧
      allocation check_c75a32c3a4b7_7 x = .yes ∧ x.performed check_c75a32c3a4b7_7.office check_c75a32c3a4b7_7.matter = .no :=
  missing_iff _ _
example : tests check_c75a32c3a4b7_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十四条（节选）　文化和旅游等主管部门应当按照各自职责向可移动红色资源保护责任人提供鉴定咨询、修复指导、展览展示、专业培训等服务。
职责分工事项
-/
def check_c75a32c3a4b7_14 : Rule := ⟨.allocated, "文化和旅游等主管部门", "向可移动红色资源保护责任人提供鉴定咨询、修复指导、展览展示、专业培训等服务"⟩
theorem rule_c75a32c3a4b7_14 (x : Record) :
    assess check_c75a32c3a4b7_14 x = .missing ↔
      x.inScope check_c75a32c3a4b7_14.office check_c75a32c3a4b7_14.matter = .yes ∧
      allocation check_c75a32c3a4b7_14 x = .yes ∧ x.performed check_c75a32c3a4b7_14.office check_c75a32c3a4b7_14.matter = .no :=
  missing_iff _ _
example : tests check_c75a32c3a4b7_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
