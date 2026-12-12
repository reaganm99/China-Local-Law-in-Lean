import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第十二条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_acbe2022b5f8_12 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_acbe2022b5f8_12 (e : Evidence) :
    review check_acbe2022b5f8_12 e = .complete ↔ fulfilled check_acbe2022b5f8_12 e :=
  complete_iff check_acbe2022b5f8_12 e
example : tests check_acbe2022b5f8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十六条（节选）　在定期检查和跟踪监测中，发现未及时组织编制保护发展规划、违反保护发展规划开发建设、对传统格局及传统建筑保护不力等问题的，市住房城乡建设部门应当及时向所在地县（市、区）人民政府提出整改意见。
及时办理
-/
def check_caf39de3900f_16 : Rule := ⟨.time, "在定期检查和跟踪监测中，发现未及时组织编制保护发展规划、违反保护发展规划开发建设、对传统格局及传统建筑保护不力等问题的，市住房城乡建设部门", "及时", "向所在地县（市、区）人民政府提出整改意见"⟩
theorem rule_caf39de3900f_16 (e : Evidence) :
    review check_caf39de3900f_16 e = .complete ↔ fulfilled check_caf39de3900f_16 e :=
  complete_iff check_caf39de3900f_16 e
example : tests check_caf39de3900f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十七条（节选）　县（市、区）传统村落保护主管部门应当会同自然资源和规划、农业农村、文化（文物）旅游等部门做好传统村落、传统建筑普查工作，
会同办理
-/
def check_caf39de3900f_17 : Rule := ⟨.joint, "县（市、区）传统村落保护主管部门", "会同自然资源和规划、农业农村、文化（文物）旅游等部门", "做好传统村落、传统建筑普查工作"⟩
theorem rule_caf39de3900f_17 (e : Evidence) :
    review check_caf39de3900f_17 e = .complete ↔ fulfilled check_caf39de3900f_17 e :=
  complete_iff check_caf39de3900f_17 e
example : tests check_caf39de3900f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十四条（节选）　市住房城乡建设部门应当会同自然资源和规划、农业农村、文化（文物）旅游等部门根据有关规定制定传统建筑认定标准和保护办法。
会同办理
-/
def check_caf39de3900f_24 : Rule := ⟨.joint, "市住房城乡建设部门", "会同自然资源和规划、农业农村、文化（文物）旅游等部门", "根据有关规定制定传统建筑认定标准和保护办法"⟩
theorem rule_caf39de3900f_24 (e : Evidence) :
    review check_caf39de3900f_24 e = .complete ↔ fulfilled check_caf39de3900f_24 e :=
  complete_iff check_caf39de3900f_24 e
example : tests check_caf39de3900f_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第五十条（节选）　常务委员会公告及其颁布的地方性法规应当及时在金华市人民代表大会常务委员会公报和金华人大网及《金华日报》上全文刊载。
及时办理
-/
def check_9b09218cc756_50 : Rule := ⟨.time, "常务委员会公告及其颁布的地方性法规", "及时", "在金华市人民代表大会常务委员会公报和金华人大网及《金华日报》上全文刊载"⟩
theorem rule_9b09218cc756_50 (e : Evidence) :
    review check_9b09218cc756_50 e = .complete ↔ fulfilled check_9b09218cc756_50 e :=
  complete_iff check_9b09218cc756_50 e
example : tests check_9b09218cc756_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十六条（节选）　永久性绿地，应当向社会公布并在显著位置设立告示牌。
社会公开
-/
def check_76c62f684cd1_26 : Rule := ⟨.publicNotice, "永久性绿地，", "向社会", "公布并在显著位置设立告示牌"⟩
theorem rule_76c62f684cd1_26 (e : Evidence) :
    review check_76c62f684cd1_26 e = .complete ↔ fulfilled check_76c62f684cd1_26 e :=
  complete_iff check_76c62f684cd1_26 e
example : tests check_76c62f684cd1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十七条（节选）　城市绿化行政主管部门应当及时指导和监督城市绿化养护管理责任人进行修剪，
及时办理
-/
def check_76c62f684cd1_27 : Rule := ⟨.time, "城市绿化行政主管部门", "及时", "指导和监督城市绿化养护管理责任人进行修剪"⟩
theorem rule_76c62f684cd1_27 (e : Evidence) :
    review check_76c62f684cd1_27 e = .complete ↔ fulfilled check_76c62f684cd1_27 e :=
  complete_iff check_76c62f684cd1_27 e
example : tests check_76c62f684cd1_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第八条（节选）　警察、消防救援人员、教师、保安、导游以及从事公共交通服务、建筑工程施工管理、安全生产管理等人员，应当定期参加应急救助培训。
周期办理
-/
def check_e03528d0807d_8 : Rule := ⟨.period, "警察、消防救援人员、教师、保安、导游以及从事公共交通服务、建筑工程施工管理、安全生产管理等人员，", "定期", "参加应急救助培训"⟩
theorem rule_e03528d0807d_8 (e : Evidence) :
    review check_e03528d0807d_8 e = .complete ↔ fulfilled check_e03528d0807d_8 e :=
  complete_iff check_e03528d0807d_8 e
example : tests check_e03528d0807d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第四十一条（节选）　专有部分存在安全隐患，危及公共利益或者他人合法权益的，业主或者非业主使用人应当及时维修养护、消除危险，
及时办理
-/
def check_9d30557dfcb1_41 : Rule := ⟨.time, "专有部分存在安全隐患，危及公共利益或者他人合法权益的，业主或者非业主使用人", "及时", "维修养护、消除危险"⟩
theorem rule_9d30557dfcb1_41 (e : Evidence) :
    review check_9d30557dfcb1_41 e = .complete ↔ fulfilled check_9d30557dfcb1_41 e :=
  complete_iff check_9d30557dfcb1_41 e
example : tests check_9d30557dfcb1_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第二十二条（节选）　特种设备安全监督管理部门接到电梯事故报告后，应当及时启动应急预案，
及时办理
-/
def check_d935fa7b2b65_22 : Rule := ⟨.time, "特种设备安全监督管理部门接到电梯事故报告后，", "及时", "启动应急预案"⟩
theorem rule_d935fa7b2b65_22 (e : Evidence) :
    review check_d935fa7b2b65_22 e = .complete ↔ fulfilled check_d935fa7b2b65_22 e :=
  complete_iff check_d935fa7b2b65_22 e
example : tests check_d935fa7b2b65_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文节选
第十一条（节选）　公安机关、应急管理部门接到举报后应当及时受理查处，
及时办理
-/
def check_b039450a4050_11 : Rule := ⟨.time, "公安机关、应急管理部门接到举报后", "及时", "受理查处"⟩
theorem rule_b039450a4050_11 (e : Evidence) :
    review check_b039450a4050_11 e = .complete ↔ fulfilled check_b039450a4050_11 e :=
  complete_iff check_b039450a4050_11 e
example : tests check_b039450a4050_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第三十一条（节选）　施工（作业）过程中出现危及或者可能危及轨道交通安全情形的，建设（作业）单位或者个人应当立即停止施工（作业），
立即办理
-/
def check_f0df844969d1_31 : Rule := ⟨.time, "施工（作业）过程中出现危及或者可能危及轨道交通安全情形的，建设（作业）单位或者个人", "立即", "停止施工（作业）"⟩
theorem rule_f0df844969d1_31 (e : Evidence) :
    review check_f0df844969d1_31 e = .complete ↔ fulfilled check_f0df844969d1_31 e :=
  complete_iff check_f0df844969d1_31 e
example : tests check_f0df844969d1_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第三十八条（节选）　轨道交通运营过程中发生突发事件，轨道交通运营单位应当立即启动具体应急预案，
立即办理
-/
def check_f0df844969d1_38 : Rule := ⟨.time, "轨道交通运营过程中发生突发事件，轨道交通运营单位", "立即", "启动具体应急预案"⟩
theorem rule_f0df844969d1_38 (e : Evidence) :
    review check_f0df844969d1_38 e = .complete ↔ fulfilled check_f0df844969d1_38 e :=
  complete_iff check_f0df844969d1_38 e
example : tests check_f0df844969d1_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
