import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在其常务委员会公报和《运城日报》上刊登，
及时办理
-/
def check_5da7cfe53458_64 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，", "及时", "在其常务委员会公报和《运城日报》上刊登"⟩
theorem rule_5da7cfe53458_64 (e : Evidence) :
    review check_5da7cfe53458_64 e = .complete ↔ fulfilled check_5da7cfe53458_64 e :=
  complete_iff check_5da7cfe53458_64 e
example : tests check_5da7cfe53458_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十二条（节选）　清理责任人应当及时清扫责任区域内的生活垃圾，
及时办理
-/
def check_d49ce57f65e5_12 : Rule := ⟨.time, "清理责任人", "及时", "清扫责任区域内的生活垃圾"⟩
theorem rule_d49ce57f65e5_12 (e : Evidence) :
    review check_d49ce57f65e5_12 e = .complete ↔ fulfilled check_d49ce57f65e5_12 e :=
  complete_iff check_d49ce57f65e5_12 e
example : tests check_d49ce57f65e5_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十五条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同环境保护主管部门指导和督促乡镇、村因地制宜建设污水处理设施以及配套管网，
会同办理
-/
def check_d49ce57f65e5_25 : Rule := ⟨.joint, "县（市、区）人民政府住房和城乡建设主管部门", "会同环境保护主管部门", "指导和督促乡镇、村因地制宜建设污水处理设施以及配套管网"⟩
theorem rule_d49ce57f65e5_25 (e : Evidence) :
    review check_d49ce57f65e5_25 e = .complete ↔ fulfilled check_d49ce57f65e5_25 e :=
  complete_iff check_d49ce57f65e5_25 e
example : tests check_d49ce57f65e5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十四条（节选）　国家湿地公园所在地的县（市、区）人民政府林业草原主管部门和国家湿地公园管理机构应当定期组织开展国家湿地公园范围内的湿地资源调查和评估工作，
周期办理
-/
def check_e4ea228da7ef_14 : Rule := ⟨.period, "国家湿地公园所在地的县（市、区）人民政府林业草原主管部门和国家湿地公园管理机构", "定期", "组织开展国家湿地公园范围内的湿地资源调查和评估工作"⟩
theorem rule_e4ea228da7ef_14 (e : Evidence) :
    review check_e4ea228da7ef_14 e = .complete ↔ fulfilled check_e4ea228da7ef_14 e :=
  complete_iff check_e4ea228da7ef_14 e
example : tests check_e4ea228da7ef_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三十条（节选）　市人民政府和流域内县（市、区）人民政府应当定期向本级人民代表大会及其常务委员会报告涑水河流域生态修复与保护情况。
周期办理
-/
def check_9e1b5bf1216a_30 : Rule := ⟨.period, "市人民政府和流域内县（市、区）人民政府", "定期", "向本级人民代表大会及其常务委员会报告涑水河流域生态修复与保护情况"⟩
theorem rule_9e1b5bf1216a_30 (e : Evidence) :
    review check_9e1b5bf1216a_30 e = .complete ↔ fulfilled check_9e1b5bf1216a_30 e :=
  complete_iff check_9e1b5bf1216a_30 e
example : tests check_9e1b5bf1216a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第三十九条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门应当每年制定电梯安全监督检查计划，
逐年办理
-/
def check_06d3b005f081_39 : Rule := ⟨.period, "市、县（市、区）人民政府特种设备安全监督管理部门", "每年", "制定电梯安全监督检查计划"⟩
theorem rule_06d3b005f081_39 (e : Evidence) :
    review check_06d3b005f081_39 e = .complete ↔ fulfilled check_06d3b005f081_39 e :=
  complete_iff check_06d3b005f081_39 e
example : tests check_06d3b005f081_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
