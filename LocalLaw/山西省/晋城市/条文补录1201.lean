import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第四十二条（节选）　受理机构接到投诉，应当及时进行处理或者移交有关部门处理，
及时办理
-/
def check_97b272618250_42 : Rule := ⟨.time, "受理机构接到投诉，", "及时", "进行处理或者移交有关部门处理"⟩
theorem rule_97b272618250_42 (e : Evidence) :
    review check_97b272618250_42 e = .complete ↔ fulfilled check_97b272618250_42 e :=
  complete_iff check_97b272618250_42 e
example : tests check_97b272618250_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十条（节选）　市、县（市）人民政府规划和自然资源部门应当会同民政部门编制养老服务设施专项规划，
会同办理
-/
def check_63739f6a5d7f_10 : Rule := ⟨.joint, "市、县（市）人民政府规划和自然资源部门", "会同民政部门", "编制养老服务设施专项规划"⟩
theorem rule_63739f6a5d7f_10 (e : Evidence) :
    review check_63739f6a5d7f_10 e = .complete ↔ fulfilled check_63739f6a5d7f_10 e :=
  complete_iff check_63739f6a5d7f_10 e
example : tests check_63739f6a5d7f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三十五条（节选）　以委托管理方式运营的，运营方应当定期向委托方报告机构资产、运营以及其他重大情况。
周期办理
-/
def check_63739f6a5d7f_35 : Rule := ⟨.period, "以委托管理方式运营的，运营方", "定期", "向委托方报告机构资产、运营以及其他重大情况"⟩
theorem rule_63739f6a5d7f_35 (e : Evidence) :
    review check_63739f6a5d7f_35 e = .complete ↔ fulfilled check_63739f6a5d7f_35 e :=
  complete_iff check_63739f6a5d7f_35 e
example : tests check_63739f6a5d7f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、《太行日报》和晋城人大网上发布。
及时办理
-/
def check_a4984693d1e8_68 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、《太行日报》和晋城人大网上发布"⟩
theorem rule_a4984693d1e8_68 (e : Evidence) :
    review check_a4984693d1e8_68 e = .complete ↔ fulfilled check_a4984693d1e8_68 e :=
  complete_iff check_a4984693d1e8_68 e
example : tests check_a4984693d1e8_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十四条（节选）　城市公共供水设施发生故障或者管道爆裂，公共供水单位应当立即组织抢修，
立即办理
-/
def check_5800c291cb21_34 : Rule := ⟨.time, "城市公共供水设施发生故障或者管道爆裂，公共供水单位", "立即", "组织抢修"⟩
theorem rule_5800c291cb21_34 (e : Evidence) :
    review check_5800c291cb21_34 e = .complete ↔ fulfilled check_5800c291cb21_34 e :=
  complete_iff check_5800c291cb21_34 e
example : tests check_5800c291cb21_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四十六条（节选）　居民二次供水水质出现异常时，管理和维护单位应当立即启动应急处置预案，
立即办理
-/
def check_5800c291cb21_46 : Rule := ⟨.time, "居民二次供水水质出现异常时，管理和维护单位", "立即", "启动应急处置预案"⟩
theorem rule_5800c291cb21_46 (e : Evidence) :
    review check_5800c291cb21_46 e = .complete ↔ fulfilled check_5800c291cb21_46 e :=
  complete_iff check_5800c291cb21_46 e
example : tests check_5800c291cb21_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第七条（节选）　市、县（市、区）人民政府应当定期开展星级公园、园林单位、园林小区和园林道路等创建活动。
周期办理
-/
def check_2d6f0502d85c_7 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "开展星级公园、园林单位、园林小区和园林道路等创建活动"⟩
theorem rule_2d6f0502d85c_7 (e : Evidence) :
    review check_2d6f0502d85c_7 e = .complete ↔ fulfilled check_2d6f0502d85c_7 e :=
  complete_iff check_2d6f0502d85c_7 e
example : tests check_2d6f0502d85c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第三十条（节选）　因事故、事件等损坏城市绿化及其设施的，事故责任人承担赔偿责任，查处部门应当及时通知城市绿化主管部门。
及时办理
-/
def check_2d6f0502d85c_30 : Rule := ⟨.time, "因事故、事件等损坏城市绿化及其设施的，事故责任人承担赔偿责任，查处部门", "及时", "通知城市绿化主管部门"⟩
theorem rule_2d6f0502d85c_30 (e : Evidence) :
    review check_2d6f0502d85c_30 e = .complete ↔ fulfilled check_2d6f0502d85c_30 e :=
  complete_iff check_2d6f0502d85c_30 e
example : tests check_2d6f0502d85c_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十六条（节选）　有关部门应当向社会公布对不文明行为举报和投诉的方式、流程及办理时限，
社会公开
-/
def check_e810d1c5a589_26 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布对不文明行为举报和投诉的方式、流程及办理时限"⟩
theorem rule_e810d1c5a589_26 (e : Evidence) :
    review check_e810d1c5a589_26 e = .complete ↔ fulfilled check_e810d1c5a589_26 e :=
  complete_iff check_e810d1c5a589_26 e
example : tests check_e810d1c5a589_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十一条（节选）　市、县（市、区）生态环境主管部门应当会同农业农村主管部门根据相关法律划定畜禽养殖禁养区，
会同办理
-/
def check_597826c4111f_31 : Rule := ⟨.joint, "市、县（市、区）生态环境主管部门", "会同农业农村主管部门", "根据相关法律划定畜禽养殖禁养区"⟩
theorem rule_597826c4111f_31 (e : Evidence) :
    review check_597826c4111f_31 e = .complete ↔ fulfilled check_597826c4111f_31 e :=
  complete_iff check_597826c4111f_31 e
example : tests check_597826c4111f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十二条（节选）　市、县（市、区）人民政府自然资源主管部门或者林业主管部门应当定期对流域范围内的湿地资源及湿地被侵占情况进行调查，
周期办理
-/
def check_597826c4111f_42 : Rule := ⟨.period, "市、县（市、区）人民政府自然资源主管部门或者林业主管部门", "定期", "对流域范围内的湿地资源及湿地被侵占情况进行调查"⟩
theorem rule_597826c4111f_42 (e : Evidence) :
    review check_597826c4111f_42 e = .complete ↔ fulfilled check_597826c4111f_42 e :=
  complete_iff check_597826c4111f_42 e
example : tests check_597826c4111f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第二条（节选）　湿地公园内列入国家重要湿地、省级重要湿地名录的区域，应当依照有关法律、法规的规定实施保护。
依指定依据办理
-/
def check_2b42f313ba9f_2 : Rule := ⟨.basis, "湿地公园内列入国家重要湿地、省级重要湿地名录的区域，", "依照有关法律、法规的规定", "实施保护"⟩
theorem rule_2b42f313ba9f_2 (e : Evidence) :
    review check_2b42f313ba9f_2 e = .complete ↔ fulfilled check_2b42f313ba9f_2 e :=
  complete_iff check_2b42f313ba9f_2 e
example : tests check_2b42f313ba9f_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第二十一条（节选）　活动结束后，应当及时清理场地，
及时办理
-/
def check_2b42f313ba9f_21 : Rule := ⟨.time, "活动结束后，", "及时", "清理场地"⟩
theorem rule_2b42f313ba9f_21 (e : Evidence) :
    review check_2b42f313ba9f_21 e = .complete ↔ fulfilled check_2b42f313ba9f_21 e :=
  complete_iff check_2b42f313ba9f_21 e
example : tests check_2b42f313ba9f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十条（节选）　市人民政府商务主管部门应当会同有关部门制定并公布可回收物目录，
会同办理
-/
def check_f9da8cd4ec11_40 : Rule := ⟨.joint, "市人民政府商务主管部门", "会同有关部门", "制定并公布可回收物目录"⟩
theorem rule_f9da8cd4ec11_40 (e : Evidence) :
    review check_f9da8cd4ec11_40 e = .complete ↔ fulfilled check_f9da8cd4ec11_40 e :=
  complete_iff check_f9da8cd4ec11_40 e
example : tests check_f9da8cd4ec11_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十八条（节选）　市、县（市、区）人民政府确定的生活垃圾分类管理部门应当会同有关部门制定生活垃圾管理应急预案，
会同办理
-/
def check_f9da8cd4ec11_48 : Rule := ⟨.joint, "市、县（市、区）人民政府确定的生活垃圾分类管理部门", "会同有关部门", "制定生活垃圾管理应急预案"⟩
theorem rule_f9da8cd4ec11_48 (e : Evidence) :
    review check_f9da8cd4ec11_48 e = .complete ↔ fulfilled check_f9da8cd4ec11_48 e :=
  complete_iff check_f9da8cd4ec11_48 e
example : tests check_f9da8cd4ec11_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十条（节选）　生活垃圾分类管理部门应当会同其他负有监督管理职责的部门建立举报制度，
会同办理
-/
def check_f9da8cd4ec11_50 : Rule := ⟨.joint, "生活垃圾分类管理部门", "会同其他负有监督管理职责的部门", "建立举报制度"⟩
theorem rule_f9da8cd4ec11_50 (e : Evidence) :
    review check_f9da8cd4ec11_50 e = .complete ↔ fulfilled check_f9da8cd4ec11_50 e :=
  complete_iff check_f9da8cd4ec11_50 e
example : tests check_f9da8cd4ec11_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第二十九条（节选）　属于严重事故隐患的，应当立即书面告知使用单位和维保单位采取相应措施，
立即办理
-/
def check_902c95b2f951_29 : Rule := ⟨.time, "属于严重事故隐患的，", "立即", "书面告知使用单位和维保单位采取相应措施"⟩
theorem rule_902c95b2f951_29 (e : Evidence) :
    review check_902c95b2f951_29 e = .complete ↔ fulfilled check_902c95b2f951_29 e :=
  complete_iff check_902c95b2f951_29 e
example : tests check_902c95b2f951_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
