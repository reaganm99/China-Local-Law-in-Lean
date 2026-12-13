import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第二条（节选）　省人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项，适用本规定。
直接适用与事项核对
-/
def check_89b11d5aa2ba_2 : Rule :=
  ⟨none, "省人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项", .direct, "本规定", false⟩
theorem rule_89b11d5aa2ba_2 (e : Evidence) :
    review check_89b11d5aa2ba_2 e = expected check_89b11d5aa2ba_2 ↔ applies check_89b11d5aa2ba_2 e :=
  conclusion_iff check_89b11d5aa2ba_2 e
example : tests check_89b11d5aa2ba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第四条（节选）　常务委员会会议的准备、召开以及会议期间的相关工作适用本规则。
直接适用与事项核对
-/
def check_6c4c3da238b9_4 : Rule :=
  ⟨none, "常务委员会会议的准备、召开以及会议期间的相关工作", .direct, "本规则", false⟩
theorem rule_6c4c3da238b9_4 (e : Evidence) :
    review check_6c4c3da238b9_4 e = expected check_6c4c3da238b9_4 ↔ applies check_6c4c3da238b9_4 e :=
  conclusion_iff check_6c4c3da238b9_4 e
example : tests check_6c4c3da238b9_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二条（节选）　在本省行政区域内募捐人面向社会公众公开募集财产用于公益事业以及相关活动，适用本条例。
直接适用与事项核对
-/
def check_34028403cd11_2 : Rule :=
  ⟨some "在本省行政区域内", "募捐人面向社会公众公开募集财产用于公益事业以及相关活动", .direct, "本条例", false⟩
theorem rule_34028403cd11_2 (e : Evidence) :
    review check_34028403cd11_2 e = expected check_34028403cd11_2 ↔ applies check_34028403cd11_2 e :=
  conclusion_iff check_34028403cd11_2 e
example : tests check_34028403cd11_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第三十二条（节选）　国有农用地和未利用地的开发整理，参照本条例执行。
参照执行与事项核对
-/
def check_1cfac0445d67_32 : Rule :=
  ⟨none, "国有农用地和未利用地的开发整理", .byReference, "本条例执行", false⟩
theorem rule_1cfac0445d67_32 (e : Evidence) :
    review check_1cfac0445d67_32 e = expected check_1cfac0445d67_32 ↔ applies check_1cfac0445d67_32 e :=
  conclusion_iff check_1cfac0445d67_32 e
example : tests check_1cfac0445d67_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第四十九条（节选）　投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所的风险防范与处置参照本条例有关规定执行。
参照执行与事项核对
-/
def check_3267d4dc36fb_49 : Rule :=
  ⟨none, "投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所的风险防范与处置", .byReference, "本条例有关规定执行", true⟩
theorem rule_3267d4dc36fb_49 (e : Evidence) :
    review check_3267d4dc36fb_49 e = expected check_3267d4dc36fb_49 ↔ applies check_3267d4dc36fb_49 e :=
  conclusion_iff check_3267d4dc36fb_49 e
example : tests check_3267d4dc36fb_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第十四条（节选）　农村居民集中居住区域的消防安全管理，参照本规定执行。
参照执行与事项核对
-/
def check_7d0b331d56b6_14 : Rule :=
  ⟨none, "农村居民集中居住区域的消防安全管理", .byReference, "本规定执行", false⟩
theorem rule_7d0b331d56b6_14 (e : Evidence) :
    review check_7d0b331d56b6_14 e = expected check_7d0b331d56b6_14 ↔ applies check_7d0b331d56b6_14 e :=
  conclusion_iff check_7d0b331d56b6_14 e
example : tests check_7d0b331d56b6_14 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五十四条（节选）　国家机关、事业单位、社会团体的安全生产参照本条例执行。
参照执行与事项核对
-/
def check_a33ab50857a3_54 : Rule :=
  ⟨none, "国家机关、事业单位、社会团体的安全生产", .byReference, "本条例执行", false⟩
theorem rule_a33ab50857a3_54 (e : Evidence) :
    review check_a33ab50857a3_54 e = expected check_a33ab50857a3_54 ↔ applies check_a33ab50857a3_54 e :=
  conclusion_iff check_a33ab50857a3_54 e
example : tests check_a33ab50857a3_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第二条（节选）　本办法适用于行政区域内从事农业技术推广与应用的一切活动。
直接适用与事项核对
-/
def check_0850954ee4bd_2 : Rule :=
  ⟨none, "行政区域内从事农业技术推广与应用的一切活动", .direct, "本办法", false⟩
theorem rule_0850954ee4bd_2 (e : Evidence) :
    review check_0850954ee4bd_2 e = expected check_0850954ee4bd_2 ↔ applies check_0850954ee4bd_2 e :=
  conclusion_iff check_0850954ee4bd_2 e
example : tests check_0850954ee4bd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第三十三条（节选）　辖有农村土地的城市居民委员会发包土地的，参照本办法执行。
参照执行与事项核对
-/
def check_48c22238d545_33 : Rule :=
  ⟨none, "辖有农村土地的城市居民委员会发包土地的", .byReference, "本办法执行", false⟩
theorem rule_48c22238d545_33 (e : Evidence) :
    review check_48c22238d545_33 e = expected check_48c22238d545_33 ↔ applies check_48c22238d545_33 e :=
  conclusion_iff check_48c22238d545_33 e
example : tests check_48c22238d545_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二条（节选）　本办法适用于城市居民委员会和乡、民族乡、镇人民政府所在地设立的居民委员会。
直接适用与事项核对
-/
def check_6751b24836d2_2 : Rule :=
  ⟨none, "城市居民委员会和乡、民族乡、镇人民政府所在地设立的居民委员会", .direct, "本办法", false⟩
theorem rule_6751b24836d2_2 (e : Evidence) :
    review check_6751b24836d2_2 e = expected check_6751b24836d2_2 ↔ applies check_6751b24836d2_2 e :=
  conclusion_iff check_6751b24836d2_2 e
example : tests check_6751b24836d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十七条（节选）　抢险救灾及其他临时性建设工程以及农民自建低层住房的勘察设计活动不适用本条例。
排除适用与事项核对
-/
def check_3a45e4edce13_47 : Rule :=
  ⟨none, "抢险救灾及其他临时性建设工程以及农民自建低层住房的勘察设计活动", .exclude, "本条例", false⟩
theorem rule_3a45e4edce13_47 (e : Evidence) :
    review check_3a45e4edce13_47 e = expected check_3a45e4edce13_47 ↔ applies check_3a45e4edce13_47 e :=
  conclusion_iff check_3a45e4edce13_47 e
example : tests check_3a45e4edce13_47 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十七条（节选）　私人规模建房、用于商贸经营或者涉及公共安全的临时性房屋建筑活动和监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_c7d028f60503_47 : Rule :=
  ⟨none, "私人规模建房、用于商贸经营或者涉及公共安全的临时性房屋建筑活动和监督管理", .byReference, "本条例执行", false⟩
theorem rule_c7d028f60503_47 (e : Evidence) :
    review check_c7d028f60503_47 e = expected check_c7d028f60503_47 ↔ applies check_c7d028f60503_47 e :=
  conclusion_iff check_c7d028f60503_47 e
example : tests check_c7d028f60503_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第二条（节选）　本省行政区域内经国务院批准设立、纳入开发区管理序列的海关特殊监管区，参照本条例执行。
参照执行与事项核对
-/
def check_119c4f63454a_2 : Rule :=
  ⟨some "本省行政区域内", "经国务院批准设立、纳入开发区管理序列的海关特殊监管区", .byReference, "本条例执行", false⟩
theorem rule_119c4f63454a_2 (e : Evidence) :
    review check_119c4f63454a_2 e = expected check_119c4f63454a_2 ↔ applies check_119c4f63454a_2 e :=
  conclusion_iff check_119c4f63454a_2 e
example : tests check_119c4f63454a_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十六条（节选）　张家界市原属湘西土家族苗族自治州管辖的地方的科学技术进步工作可以参照本规定执行。
可选参照与事项核对
-/
def check_704c6151e89b_16 : Rule :=
  ⟨none, "张家界市原属湘西土家族苗族自治州管辖的地方的科学技术进步工作", .optional, "本规定执行", false⟩
theorem rule_704c6151e89b_16 (e : Evidence) :
    review check_704c6151e89b_16 e = expected check_704c6151e89b_16 ↔ applies check_704c6151e89b_16 e :=
  conclusion_iff check_704c6151e89b_16 e
example : tests check_704c6151e89b_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二条（节选）　本省湘江流域水资源管理与保护、水污染防治、水域岸线保护、生态保护以及涉及湘江保护的其他活动，适用本条例。
直接适用与事项核对
-/
def check_e44140fc931c_2 : Rule :=
  ⟨none, "本省湘江流域水资源管理与保护、水污染防治、水域岸线保护、生态保护以及涉及湘江保护的其他活动", .direct, "本条例", false⟩
theorem rule_e44140fc931c_2 (e : Evidence) :
    review check_e44140fc931c_2 e = expected check_e44140fc931c_2 ↔ applies check_e44140fc931c_2 e :=
  conclusion_iff check_e44140fc931c_2 e
example : tests check_e44140fc931c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第二条（节选）　天然气的开采和城市门站以外的管道输送，液化石油气的生产、槽车（船）运输，燃气器具的生产和沼气及其燃烧器具的管理，不适用本条例。
排除适用与事项核对
-/
def check_f34796336f02_2 : Rule :=
  ⟨none, "天然气的开采和城市门站以外的管道输送，液化石油气的生产、槽车（船）运输，燃气器具的生产和沼气及其燃烧器具的管理", .exclude, "本条例", false⟩
theorem rule_f34796336f02_2 (e : Evidence) :
    review check_f34796336f02_2 e = expected check_f34796336f02_2 ↔ applies check_f34796336f02_2 e :=
  conclusion_iff check_f34796336f02_2 e
example : tests check_f34796336f02_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第二条（节选）　风景名胜区的规划、保护、利用、管理和监督，适用本条例。
直接适用与事项核对
-/
def check_702541819ee8_2 : Rule :=
  ⟨none, "风景名胜区的规划、保护、利用、管理和监督", .direct, "本条例", false⟩
theorem rule_702541819ee8_2 (e : Evidence) :
    review check_702541819ee8_2 e = expected check_702541819ee8_2 ↔ applies check_702541819ee8_2 e :=
  conclusion_iff check_702541819ee8_2 e
example : tests check_702541819ee8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二条（节选）　机关、事业单位对其工作人员实施的专门培训，不适用本条例。
排除适用与事项核对
-/
def check_387dd6040a52_2 : Rule :=
  ⟨none, "机关、事业单位对其工作人员实施的专门培训", .exclude, "本条例", false⟩
theorem rule_387dd6040a52_2 (e : Evidence) :
    review check_387dd6040a52_2 e = expected check_387dd6040a52_2 ↔ applies check_387dd6040a52_2 e :=
  conclusion_iff check_387dd6040a52_2 e
example : tests check_387dd6040a52_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十六条（节选）　企业、事业单位建立职工大会制度的，其职权适用本条例有关规定。
直接适用与事项核对
-/
def check_ea90f1dccf19_36 : Rule :=
  ⟨none, "企业、事业单位建立职工大会制度的，其职权", .direct, "本条例有关规定", true⟩
theorem rule_ea90f1dccf19_36 (e : Evidence) :
    review check_ea90f1dccf19_36 e = expected check_ea90f1dccf19_36 ↔ applies check_ea90f1dccf19_36 e :=
  conclusion_iff check_ea90f1dccf19_36 e
example : tests check_ea90f1dccf19_36 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二条（节选）　本条例适用于本省行政区域内见义勇为人员的奖励和保护。
直接适用与事项核对
-/
def check_8e02ce192b2c_2 : Rule :=
  ⟨some "本省行政区域内", "见义勇为人员的奖励和保护", .direct, "本条例", false⟩
theorem rule_8e02ce192b2c_2 (e : Evidence) :
    review check_8e02ce192b2c_2 e = expected check_8e02ce192b2c_2 ↔ applies check_8e02ce192b2c_2 e :=
  conclusion_iff check_8e02ce192b2c_2 e
example : tests check_8e02ce192b2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第二十三条（节选）　乡镇财政机构实施财政监督，参照本条例执行。
参照执行与事项核对
-/
def check_08176057a61a_23 : Rule :=
  ⟨none, "乡镇财政机构实施财政监督", .byReference, "本条例执行", false⟩
theorem rule_08176057a61a_23 (e : Evidence) :
    review check_08176057a61a_23 e = expected check_08176057a61a_23 ↔ applies check_08176057a61a_23 e :=
  conclusion_iff check_08176057a61a_23 e
example : tests check_08176057a61a_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二条（节选）　本省非税收入的设立、征收、资金管理、票据管理以及监督检查等活动，适用本条例。
直接适用与事项核对
-/
def check_a3755dbfc8d0_2 : Rule :=
  ⟨none, "本省非税收入的设立、征收、资金管理、票据管理以及监督检查等活动", .direct, "本条例", false⟩
theorem rule_a3755dbfc8d0_2 (e : Evidence) :
    review check_a3755dbfc8d0_2 e = expected check_a3755dbfc8d0_2 ↔ applies check_a3755dbfc8d0_2 e :=
  conclusion_iff check_a3755dbfc8d0_2 e
example : tests check_a3755dbfc8d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二条（节选）　韶山风景名胜区的保护、建设和管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_0810c7e216df_2 : Rule :=
  ⟨none, "韶山风景名胜区的保护、建设和管理及其相关活动", .direct, "本条例", false⟩
theorem rule_0810c7e216df_2 (e : Evidence) :
    review check_0810c7e216df_2 e = expected check_0810c7e216df_2 ↔ applies check_0810c7e216df_2 e :=
  conclusion_iff check_0810c7e216df_2 e
example : tests check_0810c7e216df_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
