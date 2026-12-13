import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十六条（节选）　对艰苦边远地区、特殊岗位和急需紧缺人才的招聘可以按照国家有关规定办理。
转引依据与办理记录
-/
def check_0038ef84349d_16 : Rule :=
  ⟨"对艰苦边远地区、特殊岗位和急需紧缺人才的招聘可以", "国家有关规定", "办理", .direct⟩
theorem rule_0038ef84349d_16 (e : Evidence) :
    documented check_0038ef84349d_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_0038ef84349d_16.matter = .yes ∧
      e.identified check_0038ef84349d_16.basis = .yes ∧ e.fits check_0038ef84349d_16.matter check_0038ef84349d_16.basis = .yes ∧
      condition check_0038ef84349d_16.mode e = true ∧ e.performed check_0038ef84349d_16.basis check_0038ef84349d_16.action = .yes :=
  documented_iff check_0038ef84349d_16 e
example : tests check_0038ef84349d_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第六十一条（节选）　网络产品和服务提供者应当依照法律、法规规定，向未成年人提供健康安全的产品和服务，采取内容审核、实名认证、适龄提示、时长限定、消费管理等措施防止未成年人沉迷网络，履行未成年人个人信息保护、不良信息处置、投诉举报等义务，减少未成年人上网风险。
转引依据与办理记录
-/
def check_48f5db816f89_61 : Rule :=
  ⟨"网络产品和服务提供者应当", "法律、法规规定", "向未成年人提供健康安全的产品和服务，采取内容审核、实名认证、适龄提示、时长限定、消费管理等措施防止未成年人沉迷网络，履行未成年人个人信息保护、不良信息处置、投诉举报等义务，减少未成年人上网风险", .direct⟩
theorem rule_48f5db816f89_61 (e : Evidence) :
    documented check_48f5db816f89_61 e = true ↔ e.sameVersion = true ∧ e.inScope check_48f5db816f89_61.matter = .yes ∧
      e.identified check_48f5db816f89_61.basis = .yes ∧ e.fits check_48f5db816f89_61.matter check_48f5db816f89_61.basis = .yes ∧
      condition check_48f5db816f89_61.mode e = true ∧ e.performed check_48f5db816f89_61.basis check_48f5db816f89_61.action = .yes :=
  documented_iff check_48f5db816f89_61 e
example : tests check_48f5db816f89_61 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第八十条（节选）　有关未成年人诉讼权益保障、隐私保护、法律援助和司法救助等司法保护工作，依照法律、行政法规的相关规定执行。
转引依据与办理记录
-/
def check_48f5db816f89_80 : Rule :=
  ⟨"有关未成年人诉讼权益保障、隐私保护、法律援助和司法救助等司法保护工作，", "法律、行政法规的相关规定", "执行", .direct⟩
theorem rule_48f5db816f89_80 (e : Evidence) :
    documented check_48f5db816f89_80 e = true ↔ e.sameVersion = true ∧ e.inScope check_48f5db816f89_80.matter = .yes ∧
      e.identified check_48f5db816f89_80.basis = .yes ∧ e.fits check_48f5db816f89_80.matter check_48f5db816f89_80.basis = .yes ∧
      condition check_48f5db816f89_80.mode e = true ∧ e.performed check_48f5db816f89_80.basis check_48f5db816f89_80.action = .yes :=
  documented_iff check_48f5db816f89_80 e
example : tests check_48f5db816f89_80 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十一条（节选）　利用田园景观、自然生态、农村民俗文化及农民生产、生活等资源,从事为旅游者提供餐饮、住宿、观光或者农业劳作体验等服务的活动，应当依照有关法律、行政法规，取得合法用地手续、营业执照、食品经营许可证、公共场所卫生许可证等相关有效证照。
转引依据与办理记录
-/
def check_00a1e21648f1_41 : Rule :=
  ⟨"利用田园景观、自然生态、农村民俗文化及农民生产、生活等资源,从事为旅游者提供餐饮、住宿、观光或者农业劳作体验等服务的活动，应当", "有关法律、行政法规", "取得合法用地手续、营业执照、食品经营许可证、公共场所卫生许可证等相关有效证照", .direct⟩
theorem rule_00a1e21648f1_41 (e : Evidence) :
    documented check_00a1e21648f1_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_00a1e21648f1_41.matter = .yes ∧
      e.identified check_00a1e21648f1_41.basis = .yes ∧ e.fits check_00a1e21648f1_41.matter check_00a1e21648f1_41.basis = .yes ∧
      condition check_00a1e21648f1_41.mode e = true ∧ e.performed check_00a1e21648f1_41.basis check_00a1e21648f1_41.action = .yes :=
  documented_iff check_00a1e21648f1_41 e
example : tests check_00a1e21648f1_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十三条（节选）　使用水利工程供应的水，应当按照国家规定向供水单位缴纳水费。
转引依据与办理记录
-/
def check_a3309b8c371f_13 : Rule :=
  ⟨"使用水利工程供应的水，应当", "国家规定", "向供水单位缴纳水费", .direct⟩
theorem rule_a3309b8c371f_13 (e : Evidence) :
    documented check_a3309b8c371f_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3309b8c371f_13.matter = .yes ∧
      e.identified check_a3309b8c371f_13.basis = .yes ∧ e.fits check_a3309b8c371f_13.matter check_a3309b8c371f_13.basis = .yes ∧
      condition check_a3309b8c371f_13.mode e = true ∧ e.performed check_a3309b8c371f_13.basis check_a3309b8c371f_13.action = .yes :=
  documented_iff check_a3309b8c371f_13 e
example : tests check_a3309b8c371f_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十一条（节选）　新建、改建、扩建电网设施，应当依照法律法规和国家相关技术性规范进行规划建设，并与周围已建其他设施保持安全距离。
转引依据与办理记录
-/
def check_24a561237054_21 : Rule :=
  ⟨"新建、改建、扩建电网设施，应当", "法律法规和国家相关技术性规范", "进行规划建设，并与周围已建其他设施保持安全距离", .direct⟩
theorem rule_24a561237054_21 (e : Evidence) :
    documented check_24a561237054_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_24a561237054_21.matter = .yes ∧
      e.identified check_24a561237054_21.basis = .yes ∧ e.fits check_24a561237054_21.matter check_24a561237054_21.basis = .yes ∧
      condition check_24a561237054_21.mode e = true ∧ e.performed check_24a561237054_21.basis check_24a561237054_21.action = .yes :=
  documented_iff check_24a561237054_21 e
example : tests check_24a561237054_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三十条（节选）　省红十字会可以依照有关规定设立红十字基金会。
转引依据与办理记录
-/
def check_1fd4b000f950_30 : Rule :=
  ⟨"省红十字会可以", "有关规定", "设立红十字基金会", .direct⟩
theorem rule_1fd4b000f950_30 (e : Evidence) :
    documented check_1fd4b000f950_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_1fd4b000f950_30.matter = .yes ∧
      e.identified check_1fd4b000f950_30.basis = .yes ∧ e.fits check_1fd4b000f950_30.matter check_1fd4b000f950_30.basis = .yes ∧
      condition check_1fd4b000f950_30.mode e = true ∧ e.performed check_1fd4b000f950_30.basis check_1fd4b000f950_30.action = .yes :=
  documented_iff check_1fd4b000f950_30 e
example : tests check_1fd4b000f950_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十条（节选）　各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家有关规定给予表彰或者奖励。
转引依据与办理记录
-/
def check_7f384622ee36_10 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "国家有关规定", "给予表彰或者奖励", .direct⟩
theorem rule_7f384622ee36_10 (e : Evidence) :
    documented check_7f384622ee36_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f384622ee36_10.matter = .yes ∧
      e.identified check_7f384622ee36_10.basis = .yes ∧ e.fits check_7f384622ee36_10.matter check_7f384622ee36_10.basis = .yes ∧
      condition check_7f384622ee36_10.mode e = true ∧ e.performed check_7f384622ee36_10.basis check_7f384622ee36_10.action = .yes :=
  documented_iff check_7f384622ee36_10 e
example : tests check_7f384622ee36_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十七条（节选）　老年人权益保障涉及其他养老服务及其监督管理活动的，依照相关法律法规的规定执行。
转引依据与办理记录
-/
def check_7f384622ee36_37 : Rule :=
  ⟨"老年人权益保障涉及其他养老服务及其监督管理活动的，", "相关法律法规的规定", "执行", .direct⟩
theorem rule_7f384622ee36_37 (e : Evidence) :
    documented check_7f384622ee36_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f384622ee36_37.matter = .yes ∧
      e.identified check_7f384622ee36_37.basis = .yes ∧ e.fits check_7f384622ee36_37.matter check_7f384622ee36_37.basis = .yes ∧
      condition check_7f384622ee36_37.mode e = true ∧ e.performed check_7f384622ee36_37.basis check_7f384622ee36_37.action = .yes :=
  documented_iff check_7f384622ee36_37 e
example : tests check_7f384622ee36_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
