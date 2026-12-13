import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第五十二条（节选）　街道办事处、居民委员会履行乡村振兴促进工作相关职责的，适用本条例。
直接适用与事项核对
-/
def check_eb0bbe4c8b6d_52 : Rule :=
  ⟨none, "街道办事处、居民委员会履行乡村振兴促进工作相关职责的", .direct, "本条例", false⟩
theorem rule_eb0bbe4c8b6d_52 (e : Evidence) :
    review check_eb0bbe4c8b6d_52 e = expected check_eb0bbe4c8b6d_52 ↔ applies check_eb0bbe4c8b6d_52 e :=
  conclusion_iff check_eb0bbe4c8b6d_52 e
example : tests check_eb0bbe4c8b6d_52 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十五条（节选）　设区的市、县、自治县、不设区的市、市辖区人民代表大会常务委员会讨论、决定重大事项可以参照本规定执行。
可选参照与事项核对
-/
def check_0912efa70dc0_15 : Rule :=
  ⟨none, "设区的市、县、自治县、不设区的市、市辖区人民代表大会常务委员会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_0912efa70dc0_15 (e : Evidence) :
    review check_0912efa70dc0_15 e = expected check_0912efa70dc0_15 ↔ applies check_0912efa70dc0_15 e :=
  conclusion_iff check_0912efa70dc0_15 e
example : tests check_0912efa70dc0_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二条（节选）　省、市、县（含县级市、区，下同）人民政府对企业国有资产的监督管理，适用本条例。
直接适用与事项核对
-/
def check_67cfe99e8bb9_2 : Rule :=
  ⟨none, "省、市、县（含县级市、区，下同）人民政府对企业国有资产的监督管理", .direct, "本条例", false⟩
theorem rule_67cfe99e8bb9_2 (e : Evidence) :
    review check_67cfe99e8bb9_2 e = expected check_67cfe99e8bb9_2 ↔ applies check_67cfe99e8bb9_2 e :=
  conclusion_iff check_67cfe99e8bb9_2 e
example : tests check_67cfe99e8bb9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十八条（节选）　乡镇人民政府对企业各种形式的出资所形成的国有资产的监督管理，参照本条例规定执行。
参照执行与事项核对
-/
def check_67cfe99e8bb9_38 : Rule :=
  ⟨none, "乡镇人民政府对企业各种形式的出资所形成的国有资产的监督管理", .byReference, "本条例规定执行", false⟩
theorem rule_67cfe99e8bb9_38 (e : Evidence) :
    review check_67cfe99e8bb9_38 e = expected check_67cfe99e8bb9_38 ↔ applies check_67cfe99e8bb9_38 e :=
  conclusion_iff check_67cfe99e8bb9_38 e
example : tests check_67cfe99e8bb9_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五十三条（节选）　企业化管理的事业单位、民办非企业单位、个体经济组织和区域的工资集体协商，参照本条例执行。
参照执行与事项核对
-/
def check_872e9c994410_53 : Rule :=
  ⟨none, "企业化管理的事业单位、民办非企业单位、个体经济组织和区域的工资集体协商", .byReference, "本条例执行", false⟩
theorem rule_872e9c994410_53 (e : Evidence) :
    review check_872e9c994410_53 e = expected check_872e9c994410_53 ↔ applies check_872e9c994410_53 e :=
  conclusion_iff check_872e9c994410_53 e
example : tests check_872e9c994410_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二条（节选）　本省行政区域内依法设立的，或者在本省行政区域内依法开展经营活动的各类企业的合法权益保护工作，适用本条例。
直接适用与事项核对
-/
def check_53e4e1419acc_2 : Rule :=
  ⟨some "本省行政区域内", "依法设立的，或者在本省行政区域内依法开展经营活动的各类企业的合法权益保护工作", .direct, "本条例", false⟩
theorem rule_53e4e1419acc_2 (e : Evidence) :
    review check_53e4e1419acc_2 e = expected check_53e4e1419acc_2 ↔ applies check_53e4e1419acc_2 e :=
  conclusion_iff check_53e4e1419acc_2 e
example : tests check_53e4e1419acc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第四十二条（节选）　本省行政区域内审判机关、检察机关和司法行政部门辅警的招聘、使用、保障、管理等，参照本条例执行。
参照执行与事项核对
-/
def check_5a79a9060513_42 : Rule :=
  ⟨some "本省行政区域内", "审判机关、检察机关和司法行政部门辅警的招聘、使用、保障、管理等", .byReference, "本条例执行", false⟩
theorem rule_5a79a9060513_42 (e : Evidence) :
    review check_5a79a9060513_42 e = expected check_5a79a9060513_42 ↔ applies check_5a79a9060513_42 e :=
  conclusion_iff check_5a79a9060513_42 e
example : tests check_5a79a9060513_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二条（节选）　本条例适用于我省行政区域内一切机关、团体、企业事业单位和公民。
直接适用与事项核对
-/
def check_766e483c27e4_2 : Rule :=
  ⟨none, "我省行政区域内一切机关、团体、企业事业单位和公民", .direct, "本条例", false⟩
theorem rule_766e483c27e4_2 (e : Evidence) :
    review check_766e483c27e4_2 e = expected check_766e483c27e4_2 ↔ applies check_766e483c27e4_2 e :=
  conclusion_iff check_766e483c27e4_2 e
example : tests check_766e483c27e4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三条（节选）　本条例适用于我省农业集体经济组织与其成员或者其他承包者之间订立的土地及其他生产经营项目的承包合同。
直接适用与事项核对
-/
def check_77494c24e603_3 : Rule :=
  ⟨none, "我省农业集体经济组织与其成员或者其他承包者之间订立的土地及其他生产经营项目的承包合同", .direct, "本条例", false⟩
theorem rule_77494c24e603_3 (e : Evidence) :
    review check_77494c24e603_3 e = expected check_77494c24e603_3 ↔ applies check_77494c24e603_3 e :=
  conclusion_iff check_77494c24e603_3 e
example : tests check_77494c24e603_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十九条（节选）　农业集体经济组织内部的独立企业的承包经营不适用本条例。
排除适用与事项核对
-/
def check_77494c24e603_39 : Rule :=
  ⟨none, "农业集体经济组织内部的独立企业的承包经营", .exclude, "本条例", false⟩
theorem rule_77494c24e603_39 (e : Evidence) :
    review check_77494c24e603_39 e = expected check_77494c24e603_39 ↔ applies check_77494c24e603_39 e :=
  conclusion_iff check_77494c24e603_39 e
example : tests check_77494c24e603_39 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十八条（节选）　农村的燃气管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_94644be9d427_58 : Rule :=
  ⟨none, "农村的燃气管理", .byReference, "本条例的规定执行", false⟩
theorem rule_94644be9d427_58 (e : Evidence) :
    review check_94644be9d427_58 e = expected check_94644be9d427_58 ↔ applies check_94644be9d427_58 e :=
  conclusion_iff check_94644be9d427_58 e
example : tests check_94644be9d427_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二条（节选）　本条例适用于本省城镇规划区内城镇绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_6dc80aa549da_2 : Rule :=
  ⟨none, "本省城镇规划区内城镇绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_6dc80aa549da_2 (e : Evidence) :
    review check_6dc80aa549da_2 e = expected check_6dc80aa549da_2 ↔ applies check_6dc80aa549da_2 e :=
  conclusion_iff check_6dc80aa549da_2 e
example : tests check_6dc80aa549da_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三条（节选）　本条例适用于大伙房水库输水工程水量分配与运行管理、工程安全与水源保护工作。
直接适用与事项核对
-/
def check_f03923fd2e64_3 : Rule :=
  ⟨none, "大伙房水库输水工程水量分配与运行管理、工程安全与水源保护工作", .direct, "本条例", false⟩
theorem rule_f03923fd2e64_3 (e : Evidence) :
    review check_f03923fd2e64_3 e = expected check_f03923fd2e64_3 ↔ applies check_f03923fd2e64_3 e :=
  conclusion_iff check_f03923fd2e64_3 e
example : tests check_f03923fd2e64_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三条（节选）　本省公民在省外见义勇为的，参照本条例执行。
参照执行与事项核对
-/
def check_d780a4c143d3_3 : Rule :=
  ⟨none, "本省公民在省外见义勇为的", .byReference, "本条例执行", false⟩
theorem rule_d780a4c143d3_3 (e : Evidence) :
    review check_d780a4c143d3_3 e = expected check_d780a4c143d3_3 ↔ applies check_d780a4c143d3_3 e :=
  conclusion_iff check_d780a4c143d3_3 e
example : tests check_d780a4c143d3_3 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十四条（节选）　高等院校、幼儿园和面向未成年人举办的培训机构的安全管理工作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_343cf70ce6f5_44 : Rule :=
  ⟨none, "高等院校、幼儿园和面向未成年人举办的培训机构的安全管理工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_343cf70ce6f5_44 (e : Evidence) :
    review check_343cf70ce6f5_44 e = expected check_343cf70ce6f5_44 ↔ applies check_343cf70ce6f5_44 e :=
  conclusion_iff check_343cf70ce6f5_44 e
example : tests check_343cf70ce6f5_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二条（节选）　本办法适用于我省行政区域内各级人民政府和有关农业技术推广工作的单位与个人。
直接适用与事项核对
-/
def check_32defba479e6_2 : Rule :=
  ⟨none, "我省行政区域内各级人民政府和有关农业技术推广工作的单位与个人", .direct, "本办法", false⟩
theorem rule_32defba479e6_2 (e : Evidence) :
    review check_32defba479e6_2 e = expected check_32defba479e6_2 ↔ applies check_32defba479e6_2 e :=
  conclusion_iff check_32defba479e6_2 e
example : tests check_32defba479e6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三十五条（节选）　国营农（林）场及其职工设立专业合作社，参照本办法执行。
参照执行与事项核对
-/
def check_7ce4974ab7a9_35 : Rule :=
  ⟨none, "国营农（林）场及其职工设立专业合作社", .byReference, "本办法执行", false⟩
theorem rule_7ce4974ab7a9_35 (e : Evidence) :
    review check_7ce4974ab7a9_35 e = expected check_7ce4974ab7a9_35 ↔ applies check_7ce4974ab7a9_35 e :=
  conclusion_iff check_7ce4974ab7a9_35 e
example : tests check_7ce4974ab7a9_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五十四条（节选）　未设镇建制的国有农场场部、国有林场场部、国有苇场场部、国有盐场场部和独立工矿区的规划建设管理，参照本办法执行。
参照执行与事项核对
-/
def check_13dc0411ae5a_54 : Rule :=
  ⟨none, "未设镇建制的国有农场场部、国有林场场部、国有苇场场部、国有盐场场部和独立工矿区的规划建设管理", .byReference, "本办法执行", false⟩
theorem rule_13dc0411ae5a_54 (e : Evidence) :
    review check_13dc0411ae5a_54 e = expected check_13dc0411ae5a_54 ↔ applies check_13dc0411ae5a_54 e :=
  conclusion_iff check_13dc0411ae5a_54 e
example : tests check_13dc0411ae5a_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二条（节选）　本办法适用于我省的归侨、侨眷。
直接适用与事项核对
-/
def check_81124c499603_2 : Rule :=
  ⟨none, "我省的归侨、侨眷", .direct, "本办法", false⟩
theorem rule_81124c499603_2 (e : Evidence) :
    review check_81124c499603_2 e = expected check_81124c499603_2 ↔ applies check_81124c499603_2 e :=
  conclusion_iff check_81124c499603_2 e
example : tests check_81124c499603_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十七条（节选）　华侨因投资经营、子女就读、购买住房等来我省临时居住或者长期居留的，其合法权益的保护参照本办法执行。
参照执行与事项核对
-/
def check_81124c499603_27 : Rule :=
  ⟨none, "华侨因投资经营、子女就读、购买住房等来我省临时居住或者长期居留的，其合法权益的保护", .byReference, "本办法执行", false⟩
theorem rule_81124c499603_27 (e : Evidence) :
    review check_81124c499603_27 e = expected check_81124c499603_27 ↔ applies check_81124c499603_27 e :=
  conclusion_iff check_81124c499603_27 e
example : tests check_81124c499603_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三十六条（节选）　从事市场中介活动的个体工商户适用本条例。
直接适用与事项核对
-/
def check_08781e342b86_36 : Rule :=
  ⟨none, "从事市场中介活动的个体工商户", .direct, "本条例", false⟩
theorem rule_08781e342b86_36 (e : Evidence) :
    review check_08781e342b86_36 e = expected check_08781e342b86_36 ↔ applies check_08781e342b86_36 e :=
  conclusion_iff check_08781e342b86_36 e
example : tests check_08781e342b86_36 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十七条（节选）　本省行政区域内其他类型的园区，可以参照本条例执行。
可选参照与事项核对
-/
def check_520b224087ac_37 : Rule :=
  ⟨some "本省行政区域内", "其他类型的园区", .optional, "本条例执行", false⟩
theorem rule_520b224087ac_37 (e : Evidence) :
    review check_520b224087ac_37 e = expected check_520b224087ac_37 ↔ applies check_520b224087ac_37 e :=
  conclusion_iff check_520b224087ac_37 e
example : tests check_520b224087ac_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二条（节选）　公民、法人和其他组织在我省行政区域内从事技术贸易和技术贸易服务活动适用本条例。
直接适用与事项核对
-/
def check_7edd109c8392_2 : Rule :=
  ⟨none, "公民、法人和其他组织在我省行政区域内从事技术贸易和技术贸易服务活动", .direct, "本条例", false⟩
theorem rule_7edd109c8392_2 (e : Evidence) :
    review check_7edd109c8392_2 e = expected check_7edd109c8392_2 ↔ applies check_7edd109c8392_2 e :=
  conclusion_iff check_7edd109c8392_2 e
example : tests check_7edd109c8392_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二条（节选）　在本省行政区域内的和在本省行政区域内组织到省外、境外的旅游活动以及旅游开发、经营服务、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_590508e1bd80_2 : Rule :=
  ⟨some "在本省行政区域内", "的和在本省行政区域内组织到省外、境外的旅游活动以及旅游开发、经营服务、监督管理等活动", .direct, "本条例", false⟩
theorem rule_590508e1bd80_2 (e : Evidence) :
    review check_590508e1bd80_2 e = expected check_590508e1bd80_2 ↔ applies check_590508e1bd80_2 e :=
  conclusion_iff check_590508e1bd80_2 e
example : tests check_590508e1bd80_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二条（节选）　本条例适用于本省行政区域内国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办学校及其他教育机构的活动。
直接适用与事项核对
-/
def check_91b213a26f54_2 : Rule :=
  ⟨some "本省行政区域内", "国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办学校及其他教育机构的活动", .direct, "本条例", false⟩
theorem rule_91b213a26f54_2 (e : Evidence) :
    review check_91b213a26f54_2 e = expected check_91b213a26f54_2 ↔ applies check_91b213a26f54_2 e :=
  conclusion_iff check_91b213a26f54_2 e
example : tests check_91b213a26f54_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二条（节选）　在本省行政区域和管辖海域内从事气象灾害防御活动,适用本条例。
直接适用与事项核对
-/
def check_bb2b6795256d_2 : Rule :=
  ⟨none, "在本省行政区域和管辖海域内从事气象灾害防御活动,", .direct, "本条例", false⟩
theorem rule_bb2b6795256d_2 (e : Evidence) :
    review check_bb2b6795256d_2 e = expected check_bb2b6795256d_2 ↔ applies check_bb2b6795256d_2 e :=
  conclusion_iff check_bb2b6795256d_2 e
example : tests check_bb2b6795256d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第二条（节选）　出差、探亲、访友、旅游、就医人员不适用本条例。
排除适用与事项核对
-/
def check_b3c01b660b25_2 : Rule :=
  ⟨none, "出差、探亲、访友、旅游、就医人员", .exclude, "本条例", false⟩
theorem rule_b3c01b660b25_2 (e : Evidence) :
    review check_b3c01b660b25_2 e = expected check_b3c01b660b25_2 ↔ applies check_b3c01b660b25_2 e :=
  conclusion_iff check_b3c01b660b25_2 e
example : tests check_b3c01b660b25_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第二条（节选）　本条例适用于本省行政区域和管辖海域内从事海洋渔业船舶设计、制造、改造、使用、管理以及其他相关活动。
直接适用与事项核对
-/
def check_5b40b9fb44f8_2 : Rule :=
  ⟨none, "本省行政区域和管辖海域内从事海洋渔业船舶设计、制造、改造、使用、管理以及其他相关活动", .direct, "本条例", false⟩
theorem rule_5b40b9fb44f8_2 (e : Evidence) :
    review check_5b40b9fb44f8_2 e = expected check_5b40b9fb44f8_2 ↔ applies check_5b40b9fb44f8_2 e :=
  conclusion_iff check_5b40b9fb44f8_2 e
example : tests check_5b40b9fb44f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第三十四条（节选）　海洋休闲渔业船舶安全管理参照本条例执行。
参照执行与事项核对
-/
def check_5b40b9fb44f8_34 : Rule :=
  ⟨none, "海洋休闲渔业船舶安全管理", .byReference, "本条例执行", false⟩
theorem rule_5b40b9fb44f8_34 (e : Evidence) :
    review check_5b40b9fb44f8_34 e = expected check_5b40b9fb44f8_34 ↔ applies check_5b40b9fb44f8_34 e :=
  conclusion_iff check_5b40b9fb44f8_34 e
example : tests check_5b40b9fb44f8_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十八条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_7a9adcfda7c8_58 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_7a9adcfda7c8_58 (e : Evidence) :
    review check_7a9adcfda7c8_58 e = expected check_7a9adcfda7c8_58 ↔ applies check_7a9adcfda7c8_58 e :=
  conclusion_iff check_7a9adcfda7c8_58 e
example : tests check_7a9adcfda7c8_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十六条（节选）　全省内陆渔业水域可参照本条例执行。
可选参照与事项核对
-/
def check_6749f98a0a72_26 : Rule :=
  ⟨none, "全省内陆渔业水域", .optional, "本条例执行", false⟩
theorem rule_6749f98a0a72_26 (e : Evidence) :
    review check_6749f98a0a72_26 e = expected check_6749f98a0a72_26 ↔ applies check_6749f98a0a72_26 e :=
  conclusion_iff check_6749f98a0a72_26 e
example : tests check_6749f98a0a72_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯安全监督管理，不适用本条例。
排除适用与事项核对
-/
def check_e5f1bc90fe6c_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯安全监督管理", .exclude, "本条例", false⟩
theorem rule_e5f1bc90fe6c_2 (e : Evidence) :
    review check_e5f1bc90fe6c_2 e = expected check_e5f1bc90fe6c_2 ↔ applies check_e5f1bc90fe6c_2 e :=
  conclusion_iff check_e5f1bc90fe6c_2 e
example : tests check_e5f1bc90fe6c_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三条（节选）　在本省行政区域内从事畜禽饲养、收购（含贩运，下同）、屠宰和畜禽产品贮藏、运输活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_95a90ad40c50_3 : Rule :=
  ⟨some "在本省行政区域内", "从事畜禽饲养、收购（含贩运，下同）、屠宰和畜禽产品贮藏、运输活动及其监督管理", .direct, "本条例", false⟩
theorem rule_95a90ad40c50_3 (e : Evidence) :
    review check_95a90ad40c50_3 e = expected check_95a90ad40c50_3 ↔ applies check_95a90ad40c50_3 e :=
  conclusion_iff check_95a90ad40c50_3 e
example : tests check_95a90ad40c50_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二条（节选）　本条例适用于在本省行政区域内从事矿产资源勘查、开采、利用的单位和个人。
直接适用与事项核对
-/
def check_4d35f96b8c0c_2 : Rule :=
  ⟨some "在本省行政区域内", "从事矿产资源勘查、开采、利用的单位和个人", .direct, "本条例", false⟩
theorem rule_4d35f96b8c0c_2 (e : Evidence) :
    review check_4d35f96b8c0c_2 e = expected check_4d35f96b8c0c_2 ↔ applies check_4d35f96b8c0c_2 e :=
  conclusion_iff check_4d35f96b8c0c_2 e
example : tests check_4d35f96b8c0c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二条（节选）　本条例适用于我省行政区域内的节约能源及其相关的管理活动。
直接适用与事项核对
-/
def check_4aae65160395_2 : Rule :=
  ⟨none, "我省行政区域内的节约能源及其相关的管理活动", .direct, "本条例", false⟩
theorem rule_4aae65160395_2 (e : Evidence) :
    review check_4aae65160395_2 e = expected check_4aae65160395_2 ↔ applies check_4aae65160395_2 e :=
  conclusion_iff check_4aae65160395_2 e
example : tests check_4aae65160395_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三十八条（节选）　本省行政区域内专用铁路、铁路专用线的安全管理参照本条例执行。
参照执行与事项核对
-/
def check_6c13638bc8ac_38 : Rule :=
  ⟨some "本省行政区域内", "专用铁路、铁路专用线的安全管理", .byReference, "本条例执行", false⟩
theorem rule_6c13638bc8ac_38 (e : Evidence) :
    review check_6c13638bc8ac_38 e = expected check_6c13638bc8ac_38 ↔ applies check_6c13638bc8ac_38 e :=
  conclusion_iff check_6c13638bc8ac_38 e
example : tests check_6c13638bc8ac_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二条（节选）　省、市、县（含县级市、区，下同）人民代表大会及其常务委员会审查和批准预算、预算调整和决算，监督预算执行以及相关活动，适用本条例。
直接适用与事项核对
-/
def check_1310e570443d_2 : Rule :=
  ⟨none, "省、市、县（含县级市、区，下同）人民代表大会及其常务委员会审查和批准预算、预算调整和决算，监督预算执行以及相关活动", .direct, "本条例", false⟩
theorem rule_1310e570443d_2 (e : Evidence) :
    review check_1310e570443d_2 e = expected check_1310e570443d_2 ↔ applies check_1310e570443d_2 e :=
  conclusion_iff check_1310e570443d_2 e
example : tests check_1310e570443d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二条（节选）　本条例适用于在我省高速公路上通行的车辆、乘车人以及在高速公路管理范围内从事其他活动的单位和个人。
直接适用与事项核对
-/
def check_8f1a263e830b_2 : Rule :=
  ⟨none, "在我省高速公路上通行的车辆、乘车人以及在高速公路管理范围内从事其他活动的单位和个人", .direct, "本条例", false⟩
theorem rule_8f1a263e830b_2 (e : Evidence) :
    review check_8f1a263e830b_2 e = expected check_8f1a263e830b_2 ↔ applies check_8f1a263e830b_2 e :=
  conclusion_iff check_8f1a263e830b_2 e
example : tests check_8f1a263e830b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
