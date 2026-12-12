import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十四条（节选）　乡镇人民代表大会应当每年听取和审议一次乡镇人民政府关于农村村民住房建设管理和耕地保护工作的报告。
逐年办理
-/
def check_52d8074c8eb8_24 : Rule := ⟨.period, "乡镇人民代表大会", "每年", "听取和审议一次乡镇人民政府关于农村村民住房建设管理和耕地保护工作的报告"⟩
theorem rule_52d8074c8eb8_24 (e : Evidence) :
    review check_52d8074c8eb8_24 e = .complete ↔ fulfilled check_52d8074c8eb8_24 e :=
  complete_iff check_52d8074c8eb8_24 e
example : tests check_52d8074c8eb8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第十六条（节选）　农贸市场开办者应当定期进行安全事故隐患排查治理，
周期办理
-/
def check_c4557adc36ee_16 : Rule := ⟨.period, "农贸市场开办者", "定期", "进行安全事故隐患排查治理"⟩
theorem rule_c4557adc36ee_16 (e : Evidence) :
    review check_c4557adc36ee_16 e = .complete ↔ fulfilled check_c4557adc36ee_16 e :=
  complete_iff check_c4557adc36ee_16 e
example : tests check_c4557adc36ee_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第三十一条（节选）　国家机关、企事业单位等的公用厕所，在工作（营业）时间应当免费对外开放。
免费办理
-/
def check_0b8f22303edb_31 : Rule := ⟨.free, "国家机关、企事业单位等的公用厕所，在工作（营业）时间", "免费", "对外开放"⟩
theorem rule_0b8f22303edb_31 (e : Evidence) :
    review check_0b8f22303edb_31 e = .complete ↔ fulfilled check_0b8f22303edb_31 e :=
  complete_iff check_0b8f22303edb_31 e
example : tests check_0b8f22303edb_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十条（节选）　民政部门应当会同志愿服务组织建立为老志愿服务激励机制，
会同办理
-/
def check_422c45febc0c_20 : Rule := ⟨.joint, "民政部门", "会同志愿服务组织", "建立为老志愿服务激励机制"⟩
theorem rule_422c45febc0c_20 (e : Evidence) :
    review check_422c45febc0c_20 e = .complete ↔ fulfilled check_422c45febc0c_20 e :=
  complete_iff check_422c45febc0c_20 e
example : tests check_422c45febc0c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十六条（节选）　民政部门应当每年会同发改、财政、自然资源和规划、住房和城乡建设、卫生健康等部门对居家养老服务设施的配置和使用情况、居家养老服务机构的服务质量和收费情况、政府提供居家养老服务项目的实施情况等进行评估，
逐年办理
-/
def check_422c45febc0c_26 : Rule := ⟨.period, "民政部门", "每年", "会同发改、财政、自然资源和规划、住房和城乡建设、卫生健康等部门对居家养老服务设施的配置和使用情况、居家养老服务机构的服务质量和收费情况、政府提供居家养老服务项目的实施情况等进行评估"⟩
theorem rule_422c45febc0c_26 (e : Evidence) :
    review check_422c45febc0c_26 e = .complete ↔ fulfilled check_422c45febc0c_26 e :=
  complete_iff check_422c45febc0c_26 e
example : tests check_422c45febc0c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十五条（节选）　已经造成事实后果或者拒不改正的，物业服务企业和乡、镇人民政府、街道办事处应当及时报告房屋所在地房产主管部门。
及时办理
-/
def check_f75dcba1fc6f_15 : Rule := ⟨.time, "已经造成事实后果或者拒不改正的，物业服务企业和乡、镇人民政府、街道办事处", "及时", "报告房屋所在地房产主管部门"⟩
theorem rule_f75dcba1fc6f_15 (e : Evidence) :
    review check_f75dcba1fc6f_15 e = .complete ↔ fulfilled check_f75dcba1fc6f_15 e :=
  complete_iff check_f75dcba1fc6f_15 e
example : tests check_f75dcba1fc6f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第二十二条（节选）　超过设计合理使用年限继续使用的公共建筑，应当定期进行房屋安全鉴定。
周期办理
-/
def check_f75dcba1fc6f_22 : Rule := ⟨.period, "超过设计合理使用年限继续使用的公共建筑，", "定期", "进行房屋安全鉴定"⟩
theorem rule_f75dcba1fc6f_22 (e : Evidence) :
    review check_f75dcba1fc6f_22 e = .complete ↔ fulfilled check_f75dcba1fc6f_22 e :=
  complete_iff check_f75dcba1fc6f_22 e
example : tests check_f75dcba1fc6f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第二十八条（节选）　经房屋安全鉴定单位确定为危险房屋的，房屋所在地房产主管部门应当及时进行现场查勘，
及时办理
-/
def check_f75dcba1fc6f_28 : Rule := ⟨.time, "经房屋安全鉴定单位确定为危险房屋的，房屋所在地房产主管部门", "及时", "进行现场查勘"⟩
theorem rule_f75dcba1fc6f_28 (e : Evidence) :
    review check_f75dcba1fc6f_28 e = .complete ↔ fulfilled check_f75dcba1fc6f_28 e :=
  complete_iff check_f75dcba1fc6f_28 e
example : tests check_f75dcba1fc6f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十七条（节选）　有重大安全隐患的，还应当及时向同级人民政府和市房产主管部门报告。
及时办理
-/
def check_f75dcba1fc6f_37 : Rule := ⟨.time, "有重大安全隐患的，还", "及时", "向同级人民政府和市房产主管部门报告"⟩
theorem rule_f75dcba1fc6f_37 (e : Evidence) :
    review check_f75dcba1fc6f_37 e = .complete ↔ fulfilled check_f75dcba1fc6f_37 e :=
  complete_iff check_f75dcba1fc6f_37 e
example : tests check_f75dcba1fc6f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第八条（节选）　市人民政府生态环境主管部门应当会同水利等有关部门建立健全翠江干流以及郴江、大浪江、窑上河等主要支流汇入干流断面水环境质量监测网络，
会同办理
-/
def check_9e0419f1ab68_8 : Rule := ⟨.joint, "市人民政府生态环境主管部门", "会同水利等有关部门", "建立健全翠江干流以及郴江、大浪江、窑上河等主要支流汇入干流断面水环境质量监测网络"⟩
theorem rule_9e0419f1ab68_8 (e : Evidence) :
    review check_9e0419f1ab68_8 e = .complete ↔ fulfilled check_9e0419f1ab68_8 e :=
  complete_iff check_9e0419f1ab68_8 e
example : tests check_9e0419f1ab68_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
