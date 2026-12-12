import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第三十三条（节选）　市、水库水源保护区域所在的县级人民政府有关主管部门应当定期监测种植物、土壤中的重金属含量和农药残留量，
周期办理
-/
def check_c728bf1fa98c_33 : Rule := ⟨.period, "市、水库水源保护区域所在的县级人民政府有关主管部门", "定期", "监测种植物、土壤中的重金属含量和农药残留量"⟩
theorem rule_c728bf1fa98c_33 (e : Evidence) :
    review check_c728bf1fa98c_33 e = .complete ↔ fulfilled check_c728bf1fa98c_33 e :=
  complete_iff check_c728bf1fa98c_33 e
example : tests check_c728bf1fa98c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第五十七条（节选）　有关专门委员会、常务委员会有关工作机构，收到分送的审查要求或者审查建议后，应当及时提出初步审查意见，
及时办理
-/
def check_098a6b3f1848_57 : Rule := ⟨.time, "有关专门委员会、常务委员会有关工作机构，收到分送的审查要求或者审查建议后，", "及时", "提出初步审查意见"⟩
theorem rule_098a6b3f1848_57 (e : Evidence) :
    review check_098a6b3f1848_57 e = .complete ↔ fulfilled check_098a6b3f1848_57 e :=
  complete_iff check_098a6b3f1848_57 e
example : tests check_098a6b3f1848_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十三条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、三明人大网站和《三明日报》等刊载。
及时办理
-/
def check_098a6b3f1848_63 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报、三明人大网站和《三明日报》等刊载"⟩
theorem rule_098a6b3f1848_63 (e : Evidence) :
    review check_098a6b3f1848_63 e = .complete ↔ fulfilled check_098a6b3f1848_63 e :=
  complete_iff check_098a6b3f1848_63 e
example : tests check_098a6b3f1848_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十八条（节选）　市人民政府应当定期组织对重点治理工作进行评估，
周期办理
-/
def check_1ad5a704dfeb_18 : Rule := ⟨.period, "市人民政府", "定期", "组织对重点治理工作进行评估"⟩
theorem rule_1ad5a704dfeb_18 (e : Evidence) :
    review check_1ad5a704dfeb_18 e = .complete ↔ fulfilled check_1ad5a704dfeb_18 e :=
  complete_iff check_1ad5a704dfeb_18 e
example : tests check_1ad5a704dfeb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十条（节选）　公共场所的经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室等便民设施。
依指定依据办理
-/
def check_1ad5a704dfeb_20 : Rule := ⟨.basis, "公共场所的经营管理单位", "按照有关规定", "配备爱心座椅、轮椅、母婴室等便民设施"⟩
theorem rule_1ad5a704dfeb_20 (e : Evidence) :
    review check_1ad5a704dfeb_20 e = .complete ↔ fulfilled check_1ad5a704dfeb_20 e :=
  complete_iff check_1ad5a704dfeb_20 e
example : tests check_1ad5a704dfeb_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第九条（节选）　养犬管理有关部门应当向社会公布投诉举报方式，
社会公开
-/
def check_09e3fa417a65_9 : Rule := ⟨.publicNotice, "养犬管理有关部门", "向社会", "公布投诉举报方式"⟩
theorem rule_09e3fa417a65_9 (e : Evidence) :
    review check_09e3fa417a65_9 e = .complete ↔ fulfilled check_09e3fa417a65_9 e :=
  complete_iff check_09e3fa417a65_9 e
example : tests check_09e3fa417a65_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十条（节选）　犬只伤害他人的，养犬人应当立即通知被伤害人的家属或者监护人，
立即办理
-/
def check_09e3fa417a65_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "通知被伤害人的家属或者监护人"⟩
theorem rule_09e3fa417a65_20 (e : Evidence) :
    review check_09e3fa417a65_20 e = .complete ↔ fulfilled check_09e3fa417a65_20 e :=
  complete_iff check_09e3fa417a65_20 e
example : tests check_09e3fa417a65_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第六条（节选）　单位和有劳动能力的公民，应当按照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_44748d93c05a_6 : Rule := ⟨.basis, "单位和有劳动能力的公民，", "按照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_44748d93c05a_6 (e : Evidence) :
    review check_44748d93c05a_6 e = .complete ↔ fulfilled check_44748d93c05a_6 e :=
  complete_iff check_44748d93c05a_6 e
example : tests check_44748d93c05a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十二条（节选）　公共园林绿化实行社会化养护的，城市园林绿化主管部门应当定期对养护项目进行考核评价，
周期办理
-/
def check_44748d93c05a_22 : Rule := ⟨.period, "公共园林绿化实行社会化养护的，城市园林绿化主管部门", "定期", "对养护项目进行考核评价"⟩
theorem rule_44748d93c05a_22 (e : Evidence) :
    review check_44748d93c05a_22 e = .complete ↔ fulfilled check_44748d93c05a_22 e :=
  complete_iff check_44748d93c05a_22 e
example : tests check_44748d93c05a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第二十八条（节选）　对擅自张贴、涂写、刻画的文字、图案以及擅自吊挂的广告、宣传品，城市管理行政执法部门应当及时组织清除。
及时办理
-/
def check_54cd20e80166_28 : Rule := ⟨.time, "对擅自张贴、涂写、刻画的文字、图案以及擅自吊挂的广告、宣传品，城市管理行政执法部门", "及时", "组织清除"⟩
theorem rule_54cd20e80166_28 (e : Evidence) :
    review check_54cd20e80166_28 e = .complete ↔ fulfilled check_54cd20e80166_28 e :=
  complete_iff check_54cd20e80166_28 e
example : tests check_54cd20e80166_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十二条（节选）　车辆泄漏、遗撒运输人未即时清理的，城市管理行政执法部门应当立即委托环境卫生作业单位清理，
立即办理
-/
def check_54cd20e80166_32 : Rule := ⟨.time, "车辆泄漏、遗撒运输人未即时清理的，城市管理行政执法部门", "立即", "委托环境卫生作业单位清理"⟩
theorem rule_54cd20e80166_32 (e : Evidence) :
    review check_54cd20e80166_32 e = .complete ↔ fulfilled check_54cd20e80166_32 e :=
  complete_iff check_54cd20e80166_32 e
example : tests check_54cd20e80166_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十七条（节选）　化粪池应当定期维护、疏通、清掏，
周期办理
-/
def check_54cd20e80166_37 : Rule := ⟨.period, "化粪池", "定期", "维护、疏通、清掏"⟩
theorem rule_54cd20e80166_37 (e : Evidence) :
    review check_54cd20e80166_37 e = .complete ↔ fulfilled check_54cd20e80166_37 e :=
  complete_iff check_54cd20e80166_37 e
example : tests check_54cd20e80166_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第八条（节选）　有关主管部门应当向社会公布投诉举报方式，
社会公开
-/
def check_f75aaeb10db0_8 : Rule := ⟨.publicNotice, "有关主管部门", "向社会", "公布投诉举报方式"⟩
theorem rule_f75aaeb10db0_8 (e : Evidence) :
    review check_f75aaeb10db0_8 e = .complete ↔ fulfilled check_f75aaeb10db0_8 e :=
  complete_iff check_f75aaeb10db0_8 e
example : tests check_f75aaeb10db0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十三条（节选）　县住房和城乡建设主管部门应当会同市场监督管理等主管部门制定鼓励经营的项目目录，
会同办理
-/
def check_f75aaeb10db0_33 : Rule := ⟨.joint, "县住房和城乡建设主管部门", "会同市场监督管理等主管部门", "制定鼓励经营的项目目录"⟩
theorem rule_f75aaeb10db0_33 (e : Evidence) :
    review check_f75aaeb10db0_33 e = .complete ↔ fulfilled check_f75aaeb10db0_33 e :=
  complete_iff check_f75aaeb10db0_33 e
example : tests check_f75aaeb10db0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十一条（节选）　市城市管理主管部门应当会同自然资源、住房和城乡建设、交通运输、水行政、气象等部门编制相关工程建设标准图集和技术导则。
会同办理
-/
def check_53a1c2d03c6e_11 : Rule := ⟨.joint, "市城市管理主管部门", "会同自然资源、住房和城乡建设、交通运输、水行政、气象等部门", "编制相关工程建设标准图集和技术导则"⟩
theorem rule_53a1c2d03c6e_11 (e : Evidence) :
    review check_53a1c2d03c6e_11 e = .complete ↔ fulfilled check_53a1c2d03c6e_11 e :=
  complete_iff check_53a1c2d03c6e_11 e
example : tests check_53a1c2d03c6e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
