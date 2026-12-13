import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十六条（节选）　市、县、自治县人民代表大会及其常务委员会处理质询案可以参照本规定执行。
可选参照与事项核对
-/
def check_f3291d371061_16 : Rule :=
  ⟨none, "市、县、自治县人民代表大会及其常务委员会处理质询案", .optional, "本规定执行", false⟩
theorem rule_f3291d371061_16 (e : Evidence) :
    review check_f3291d371061_16 e = expected check_f3291d371061_16 ↔ applies check_f3291d371061_16 e :=
  conclusion_iff check_f3291d371061_16 e
example : tests check_f3291d371061_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第三条（节选）　省人大常委会对权限范围内的本省国家机关工作人员的任命、免职、撤职、推选或者决定代理职务以及接受辞职，适用本规定。
直接适用与事项核对
-/
def check_172da9795a45_3 : Rule :=
  ⟨none, "省人大常委会对权限范围内的本省国家机关工作人员的任命、免职、撤职、推选或者决定代理职务以及接受辞职", .direct, "本规定", false⟩
theorem rule_172da9795a45_3 (e : Evidence) :
    review check_172da9795a45_3 e = expected check_172da9795a45_3 ↔ applies check_172da9795a45_3 e :=
  conclusion_iff check_172da9795a45_3 e
example : tests check_172da9795a45_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二条（节选）　本条例适用于依法设立的、在本省行政区域内从事生产经营活动的各类企业和企业经营者。
直接适用与事项核对
-/
def check_a1b660aa61e4_2 : Rule :=
  ⟨none, "依法设立的、在本省行政区域内从事生产经营活动的各类企业和企业经营者", .direct, "本条例", false⟩
theorem rule_a1b660aa61e4_2 (e : Evidence) :
    review check_a1b660aa61e4_2 e = expected check_a1b660aa61e4_2 ↔ applies check_a1b660aa61e4_2 e :=
  conclusion_iff check_a1b660aa61e4_2 e
example : tests check_a1b660aa61e4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十五条（节选）　农民专业合作社、实行企业化管理的事业单位和经营者以及个体工商户合法权益的保护，参照本条例执行。
参照执行与事项核对
-/
def check_a1b660aa61e4_25 : Rule :=
  ⟨none, "农民专业合作社、实行企业化管理的事业单位和经营者以及个体工商户合法权益的保护", .byReference, "本条例执行", false⟩
theorem rule_a1b660aa61e4_25 (e : Evidence) :
    review check_a1b660aa61e4_25 e = expected check_a1b660aa61e4_25 ↔ applies check_a1b660aa61e4_25 e :=
  conclusion_iff check_a1b660aa61e4_25 e
example : tests check_a1b660aa61e4_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十五条（节选）　本省行政区域内的事业单位和民办非企业单位开展民主管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_3d9a3046d31d_45 : Rule :=
  ⟨some "本省行政区域内", "的事业单位和民办非企业单位开展民主管理活动", .byReference, "本条例执行", false⟩
theorem rule_3d9a3046d31d_45 (e : Evidence) :
    review check_3d9a3046d31d_45 e = expected check_3d9a3046d31d_45 ↔ applies check_3d9a3046d31d_45 e :=
  conclusion_iff check_3d9a3046d31d_45 e
example : tests check_3d9a3046d31d_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第十三条（节选）　国家机关、团体、企事业单位和其他组织举报权利的保护，适用本条例。
直接适用与事项核对
-/
def check_70956bc8fbc7_13 : Rule :=
  ⟨none, "国家机关、团体、企事业单位和其他组织举报权利的保护", .direct, "本条例", false⟩
theorem rule_70956bc8fbc7_13 (e : Evidence) :
    review check_70956bc8fbc7_13 e = expected check_70956bc8fbc7_13 ↔ applies check_70956bc8fbc7_13 e :=
  conclusion_iff check_70956bc8fbc7_13 e
example : tests check_70956bc8fbc7_13 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十五条（节选）　省人民代表大会及其常务委员会作出的法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_f96c7ddec92d_75 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_f96c7ddec92d_75 (e : Evidence) :
    review check_f96c7ddec92d_75 e = expected check_f96c7ddec92d_75 ↔ applies check_f96c7ddec92d_75 e :=
  conclusion_iff check_f96c7ddec92d_75 e
example : tests check_f96c7ddec92d_75 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十八条（节选）　港澳同胞、海外人士及其社会团体、企业的捐赠，可以参照本规定执行。
可选参照与事项核对
-/
def check_cd9f468901c0_28 : Rule :=
  ⟨none, "港澳同胞、海外人士及其社会团体、企业的捐赠", .optional, "本规定执行", false⟩
theorem rule_cd9f468901c0_28 (e : Evidence) :
    review check_cd9f468901c0_28 e = expected check_cd9f468901c0_28 ↔ applies check_cd9f468901c0_28 e :=
  conclusion_iff check_cd9f468901c0_28 e
example : tests check_cd9f468901c0_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十八条（节选）　少数民族选举的其他事项，参照本实施细则有关规定办理。
参照执行与事项核对
-/
def check_0c99e12c1a6d_18 : Rule :=
  ⟨none, "少数民族选举的其他事项", .byReference, "本实施细则有关规定办理", true⟩
theorem rule_0c99e12c1a6d_18 (e : Evidence) :
    review check_0c99e12c1a6d_18 e = expected check_0c99e12c1a6d_18 ↔ applies check_0c99e12c1a6d_18 e :=
  conclusion_iff check_0c99e12c1a6d_18 e
example : tests check_0c99e12c1a6d_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十五条（节选）　乡镇人民代表大会开展预算审查监督以及相关活动，可以参照本条例执行。
可选参照与事项核对
-/
def check_3becb9c2f46d_35 : Rule :=
  ⟨none, "乡镇人民代表大会开展预算审查监督以及相关活动", .optional, "本条例执行", false⟩
theorem rule_3becb9c2f46d_35 (e : Evidence) :
    review check_3becb9c2f46d_35 e = expected check_3becb9c2f46d_35 ↔ applies check_3becb9c2f46d_35 e :=
  conclusion_iff check_3becb9c2f46d_35 e
example : tests check_3becb9c2f46d_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十五条（节选）　海南省各级乡镇人民代表大会主席、副主席办理人民群众来信来访可参照本规定执行。
可选参照与事项核对
-/
def check_c556b32112ac_15 : Rule :=
  ⟨none, "海南省各级乡镇人民代表大会主席、副主席办理人民群众来信来访", .optional, "本规定执行", false⟩
theorem rule_c556b32112ac_15 (e : Evidence) :
    review check_c556b32112ac_15 e = expected check_c556b32112ac_15 ↔ applies check_c556b32112ac_15 e :=
  conclusion_iff check_c556b32112ac_15 e
example : tests check_c556b32112ac_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二条（节选）　本条例适用于本省城镇规划区范围内园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_aeadc4615c3a_2 : Rule :=
  ⟨none, "本省城镇规划区范围内园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_aeadc4615c3a_2 (e : Evidence) :
    review check_aeadc4615c3a_2 e = expected check_aeadc4615c3a_2 ↔ applies check_aeadc4615c3a_2 e :=
  conclusion_iff check_aeadc4615c3a_2 e
example : tests check_aeadc4615c3a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第四十二条（节选）　乡（镇）政府改为街道办事处或者村民委员会改为居民委员会的，其未被依法征收的原集体所有的农村土地承包，参照本办法执行。
参照执行与事项核对
-/
def check_12f4262db827_42 : Rule :=
  ⟨none, "乡（镇）政府改为街道办事处或者村民委员会改为居民委员会的，其未被依法征收的原集体所有的农村土地承包", .byReference, "本办法执行", false⟩
theorem rule_12f4262db827_42 (e : Evidence) :
    review check_12f4262db827_42 e = expected check_12f4262db827_42 ↔ applies check_12f4262db827_42 e :=
  conclusion_iff check_12f4262db827_42 e
example : tests check_12f4262db827_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二条（节选）　学校和其他教育机构的教育教学辅助人员、其他类型学校的教师和教育教学辅助人员，可以参照本办法的有关规定执行。
可选参照与事项核对
-/
def check_bc78baa2e6bb_2 : Rule :=
  ⟨none, "学校和其他教育机构的教育教学辅助人员、其他类型学校的教师和教育教学辅助人员", .optional, "本办法的有关规定执行", true⟩
theorem rule_bc78baa2e6bb_2 (e : Evidence) :
    review check_bc78baa2e6bb_2 e = expected check_bc78baa2e6bb_2 ↔ applies check_bc78baa2e6bb_2 e :=
  conclusion_iff check_bc78baa2e6bb_2 e
example : tests check_bc78baa2e6bb_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第四十条（节选）　不设区的市、市辖区、街道以及开发区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_c0a2890281fb_40 : Rule :=
  ⟨none, "不设区的市、市辖区、街道以及开发区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_c0a2890281fb_40 (e : Evidence) :
    review check_c0a2890281fb_40 e = expected check_c0a2890281fb_40 ↔ applies check_c0a2890281fb_40 e :=
  conclusion_iff check_c0a2890281fb_40 e
example : tests check_c0a2890281fb_40 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十六条（节选）　五指山市、东方市适用本规定。
直接适用与事项核对
-/
def check_682abff5c0bc_26 : Rule :=
  ⟨none, "五指山市、东方市", .direct, "本规定", false⟩
theorem rule_682abff5c0bc_26 (e : Evidence) :
    review check_682abff5c0bc_26 e = expected check_682abff5c0bc_26 ↔ applies check_682abff5c0bc_26 e :=
  conclusion_iff check_682abff5c0bc_26 e
example : tests check_682abff5c0bc_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十八条（节选）　从事农业生产的个人购买、使用直接用于农业生产的生产资料，参照本办法执行。
参照执行与事项核对
-/
def check_f748abf5ed92_38 : Rule :=
  ⟨none, "从事农业生产的个人购买、使用直接用于农业生产的生产资料", .byReference, "本办法执行", false⟩
theorem rule_f748abf5ed92_38 (e : Evidence) :
    review check_f748abf5ed92_38 e = expected check_f748abf5ed92_38 ↔ applies check_f748abf5ed92_38 e :=
  conclusion_iff check_f748abf5ed92_38 e
example : tests check_f748abf5ed92_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二条（节选）　在本省管辖的内陆水域、滩涂和一切海域从事渔业生产、经营、管理以及与渔业有关的活动，适用本办法。
直接适用与事项核对
-/
def check_0e1f08581592_2 : Rule :=
  ⟨none, "在本省管辖的内陆水域、滩涂和一切海域从事渔业生产、经营、管理以及与渔业有关的活动", .direct, "本办法", false⟩
theorem rule_0e1f08581592_2 (e : Evidence) :
    review check_0e1f08581592_2 e = expected check_0e1f08581592_2 ↔ applies check_0e1f08581592_2 e :=
  conclusion_iff check_0e1f08581592_2 e
example : tests check_0e1f08581592_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二条（节选）　审计机关及其派出机构开展审计监督活动，适用本条例。
直接适用与事项核对
-/
def check_c1ad6430e66b_2 : Rule :=
  ⟨none, "审计机关及其派出机构开展审计监督活动", .direct, "本条例", false⟩
theorem rule_c1ad6430e66b_2 (e : Evidence) :
    review check_c1ad6430e66b_2 e = expected check_c1ad6430e66b_2 ↔ applies check_c1ad6430e66b_2 e :=
  conclusion_iff check_c1ad6430e66b_2 e
example : tests check_c1ad6430e66b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四十四条（节选）　松涛水利工程管理机构管理的福山、跃进水库的生态环境保护参照本规定执行。
参照执行与事项核对
-/
def check_112288aac7f6_44 : Rule :=
  ⟨none, "松涛水利工程管理机构管理的福山、跃进水库的生态环境保护", .byReference, "本规定执行", false⟩
theorem rule_112288aac7f6_44 (e : Evidence) :
    review check_112288aac7f6_44 e = expected check_112288aac7f6_44 ↔ applies check_112288aac7f6_44 e :=
  conclusion_iff check_112288aac7f6_44 e
example : tests check_112288aac7f6_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第二十二条（节选）　本省实施湾长制可以参照本规定执行。
可选参照与事项核对
-/
def check_74a952cfd2f9_22 : Rule :=
  ⟨none, "本省实施湾长制", .optional, "本规定执行", false⟩
theorem rule_74a952cfd2f9_22 (e : Evidence) :
    review check_74a952cfd2f9_22 e = expected check_74a952cfd2f9_22 ↔ applies check_74a952cfd2f9_22 e :=
  conclusion_iff check_74a952cfd2f9_22 e
example : tests check_74a952cfd2f9_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二条（节选）　本省行政区域内沿海防护林的建设、管理和保护等活动，适用本规定。
直接适用与事项核对
-/
def check_8e65e8c1b75f_2 : Rule :=
  ⟨some "本省行政区域内", "沿海防护林的建设、管理和保护等活动", .direct, "本规定", false⟩
theorem rule_8e65e8c1b75f_2 (e : Evidence) :
    review check_8e65e8c1b75f_2 e = expected check_8e65e8c1b75f_2 ↔ applies check_8e65e8c1b75f_2 e :=
  conclusion_iff check_8e65e8c1b75f_2 e
example : tests check_8e65e8c1b75f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十八条（节选）　本省行政区域内内河水域的人命搜救及其相关活动，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_40a5c8f5e54a_48 : Rule :=
  ⟨some "本省行政区域内", "内河水域的人命搜救及其相关活动", .byReference, "本条例有关规定执行", true⟩
theorem rule_40a5c8f5e54a_48 (e : Evidence) :
    review check_40a5c8f5e54a_48 e = expected check_40a5c8f5e54a_48 ↔ applies check_40a5c8f5e54a_48 e :=
  conclusion_iff check_40a5c8f5e54a_48 e
example : tests check_40a5c8f5e54a_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二条（节选）　本省行政区域内燃气的规划、建设、经营、使用、设施保护和安全管理适用本条例。
直接适用与事项核对
-/
def check_1f668803a248_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划、建设、经营、使用、设施保护和安全管理", .direct, "本条例", false⟩
theorem rule_1f668803a248_2 (e : Evidence) :
    review check_1f668803a248_2 e = expected check_1f668803a248_2 ↔ applies check_1f668803a248_2 e :=
  conclusion_iff check_1f668803a248_2 e
example : tests check_1f668803a248_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
