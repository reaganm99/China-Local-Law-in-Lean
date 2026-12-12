import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十四条（节选）　网格化服务管理工作中发现重大矛盾纠纷、问题隐患、群体性事件、突发事件以及其他重大紧急情况的，网格员、信息员应当及时向乡镇人民政府（街道办事处）基层网格化服务管理工作主管部门（机构）报告，
及时办理
-/
def check_8b3dcc4daedd_24 : Rule := ⟨.time, "网格化服务管理工作中发现重大矛盾纠纷、问题隐患、群体性事件、突发事件以及其他重大紧急情况的，网格员、信息员", "及时", "向乡镇人民政府（街道办事处）基层网格化服务管理工作主管部门（机构）报告"⟩
theorem rule_8b3dcc4daedd_24 (e : Evidence) :
    review check_8b3dcc4daedd_24 e = .complete ↔ fulfilled check_8b3dcc4daedd_24 e :=
  complete_iff check_8b3dcc4daedd_24 e
example : tests check_8b3dcc4daedd_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十条（节选）　市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当定期对网格化服务管理信息平台中的数据进行问题梳理、关联分析、研判应用、工作预警，
周期办理
-/
def check_8b3dcc4daedd_30 : Rule := ⟨.period, "市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）", "定期", "对网格化服务管理信息平台中的数据进行问题梳理、关联分析、研判应用、工作预警"⟩
theorem rule_8b3dcc4daedd_30 (e : Evidence) :
    review check_8b3dcc4daedd_30 e = .complete ↔ fulfilled check_8b3dcc4daedd_30 e :=
  complete_iff check_8b3dcc4daedd_30 e
example : tests check_8b3dcc4daedd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十七条（节选）　县（市、区）、乡镇人民政府（街道办事处）城乡基层网格化服务管理工作主管部门（机构）应当向社会公布监督电话等举报渠道，
社会公开
-/
def check_8b3dcc4daedd_37 : Rule := ⟨.publicNotice, "县（市、区）、乡镇人民政府（街道办事处）城乡基层网格化服务管理工作主管部门（机构）", "向社会", "公布监督电话等举报渠道"⟩
theorem rule_8b3dcc4daedd_37 (e : Evidence) :
    review check_8b3dcc4daedd_37 e = .complete ↔ fulfilled check_8b3dcc4daedd_37 e :=
  complete_iff check_8b3dcc4daedd_37 e
example : tests check_8b3dcc4daedd_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第三十条（节选）　女职工集中的国家机关、企业事业单位应当根据有关规定配备独立的母婴室。
依指定依据办理
-/
def check_d5f9d5512713_30 : Rule := ⟨.basis, "女职工集中的国家机关、企业事业单位", "根据有关规定", "配备独立的母婴室"⟩
theorem rule_d5f9d5512713_30 (e : Evidence) :
    review check_d5f9d5512713_30 e = .complete ↔ fulfilled check_d5f9d5512713_30 e :=
  complete_iff check_d5f9d5512713_30 e
example : tests check_d5f9d5512713_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十四条（节选）　市、县（市、区）人民政府自然资源主管部门应当免费向农村村民提供具有地方特点和乡村特色的村庄设计导则、住宅设计图件；
免费办理
-/
def check_410b59294965_24 : Rule := ⟨.free, "市、县（市、区）人民政府自然资源主管部门", "免费", "向农村村民提供具有地方特点和乡村特色的村庄设计导则、住宅设计图件"⟩
theorem rule_410b59294965_24 (e : Evidence) :
    review check_410b59294965_24 e = .complete ↔ fulfilled check_410b59294965_24 e :=
  complete_iff check_410b59294965_24 e
example : tests check_410b59294965_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
