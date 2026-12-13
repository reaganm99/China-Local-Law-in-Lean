import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二条（节选）　本条例适用于郑州商代都城遗址的文物保护、科学研究、展示利用及其监督管理等活动。
直接适用与事项核对
-/
def check_842378fc4b13_2 : Rule :=
  ⟨none, "郑州商代都城遗址的文物保护、科学研究、展示利用及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_842378fc4b13_2 (e : Evidence) :
    review check_842378fc4b13_2 e = expected check_842378fc4b13_2 ↔ applies check_842378fc4b13_2 e :=
  conclusion_iff check_842378fc4b13_2 e
example : tests check_842378fc4b13_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第三十二条（节选）　本市行政区域内的其他商代遗址的保护，参照本条例执行。
参照执行与事项核对
-/
def check_842378fc4b13_32 : Rule :=
  ⟨some "本市行政区域内", "的其他商代遗址的保护", .byReference, "本条例执行", false⟩
theorem rule_842378fc4b13_32 (e : Evidence) :
    review check_842378fc4b13_32 e = expected check_842378fc4b13_32 ↔ applies check_842378fc4b13_32 e :=
  conclusion_iff check_842378fc4b13_32 e
example : tests check_842378fc4b13_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二条（节选）　直管公有住房、公共租赁住房、保障性租赁住房以及按日或者小时出租的短租住房租赁活动及其监督管理，不适用本条例。
排除适用与事项核对
-/
def check_607d4feb01b4_2 : Rule :=
  ⟨none, "直管公有住房、公共租赁住房、保障性租赁住房以及按日或者小时出租的短租住房租赁活动及其监督管理", .exclude, "本条例", false⟩
theorem rule_607d4feb01b4_2 (e : Evidence) :
    review check_607d4feb01b4_2 e = expected check_607d4feb01b4_2 ↔ applies check_607d4feb01b4_2 e :=
  conclusion_iff check_607d4feb01b4_2 e
example : tests check_607d4feb01b4_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二条（节选）　本市市区停车场的规划、建设、使用等管理工作，适用本条例。
直接适用与事项核对
-/
def check_35b11c7e1a24_2 : Rule :=
  ⟨none, "本市市区停车场的规划、建设、使用等管理工作", .direct, "本条例", false⟩
theorem rule_35b11c7e1a24_2 (e : Evidence) :
    review check_35b11c7e1a24_2 e = expected check_35b11c7e1a24_2 ↔ applies check_35b11c7e1a24_2 e :=
  conclusion_iff check_35b11c7e1a24_2 e
example : tests check_35b11c7e1a24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第五十二条（节选）　县（市）、上街区参照本条例执行。
参照执行与事项核对
-/
def check_35b11c7e1a24_52 : Rule :=
  ⟨none, "县（市）、上街区", .byReference, "本条例执行", false⟩
theorem rule_35b11c7e1a24_52 (e : Evidence) :
    review check_35b11c7e1a24_52 e = expected check_35b11c7e1a24_52 ↔ applies check_35b11c7e1a24_52 e :=
  conclusion_iff check_35b11c7e1a24_52 e
example : tests check_35b11c7e1a24_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二条（节选）　本条例适用于双槐树遗址的文物保护、考古发掘、科学研究、展示利用及其监督管理等活动。
直接适用与事项核对
-/
def check_999762774db8_2 : Rule :=
  ⟨none, "双槐树遗址的文物保护、考古发掘、科学研究、展示利用及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_999762774db8_2 (e : Evidence) :
    review check_999762774db8_2 e = expected check_999762774db8_2 ↔ applies check_999762774db8_2 e :=
  conclusion_iff check_999762774db8_2 e
example : tests check_999762774db8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第四十七条（节选）　郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域古树名木及古树后备资源的保护管理，适用本条例。
直接适用与事项核对
-/
def check_c7ab1e3d7b23_47 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域古树名木及古树后备资源的保护管理", .direct, "本条例", false⟩
theorem rule_c7ab1e3d7b23_47 (e : Evidence) :
    review check_c7ab1e3d7b23_47 e = expected check_c7ab1e3d7b23_47 ↔ applies check_c7ab1e3d7b23_47 e :=
  conclusion_iff check_c7ab1e3d7b23_47 e
example : tests check_c7ab1e3d7b23_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第三条（节选）　本市市区和县（市）、上街区人民政府所在地城市中小学校、幼儿园的规划和建设，适用本条例。
直接适用与事项核对
-/
def check_8967444abba4_3 : Rule :=
  ⟨none, "本市市区和县（市）、上街区人民政府所在地城市中小学校、幼儿园的规划和建设", .direct, "本条例", false⟩
theorem rule_8967444abba4_3 (e : Evidence) :
    review check_8967444abba4_3 e = expected check_8967444abba4_3 ↔ applies check_8967444abba4_3 e :=
  conclusion_iff check_8967444abba4_3 e
example : tests check_8967444abba4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四条（节选）　本条例适用于本市市区、建制镇的城市规划区范围内的公有房屋，以及全民所有制单位和城镇集体所有制单位所有的地处农村的公有房屋。
直接适用与事项核对
-/
def check_412aa4014a8c_4 : Rule :=
  ⟨none, "本市市区、建制镇的城市规划区范围内的公有房屋，以及全民所有制单位和城镇集体所有制单位所有的地处农村的公有房屋", .direct, "本条例", false⟩
theorem rule_412aa4014a8c_4 (e : Evidence) :
    review check_412aa4014a8c_4 e = expected check_412aa4014a8c_4 ↔ applies check_412aa4014a8c_4 e :=
  conclusion_iff check_412aa4014a8c_4 e
example : tests check_412aa4014a8c_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第五十一条（节选）　城市规划区以外的乡村集体所有制单位所有的房屋，参照本条例管理。
参照执行与事项核对
-/
def check_412aa4014a8c_51 : Rule :=
  ⟨none, "城市规划区以外的乡村集体所有制单位所有的房屋", .byReference, "本条例管理", false⟩
theorem rule_412aa4014a8c_51 (e : Evidence) :
    review check_412aa4014a8c_51 e = expected check_412aa4014a8c_51 ↔ applies check_412aa4014a8c_51 e :=
  conclusion_iff check_412aa4014a8c_51 e
example : tests check_412aa4014a8c_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第三十二条（节选）　各县（市）、上街区城市建成区养犬管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_09c82f26625d_32 : Rule :=
  ⟨none, "各县（市）、上街区城市建成区养犬管理", .optional, "本条例执行", false⟩
theorem rule_09c82f26625d_32 (e : Evidence) :
    review check_09c82f26625d_32 e = expected check_09c82f26625d_32 ↔ applies check_09c82f26625d_32 e :=
  conclusion_iff check_09c82f26625d_32 e
example : tests check_09c82f26625d_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二条（节选）　本市市区规划区、上街区规划区、县（市）人民政府所在地规划区的城市园林绿化规划、建设、保护与管理，适用本条例。
直接适用与事项核对
-/
def check_69f5f8104f3f_2 : Rule :=
  ⟨none, "本市市区规划区、上街区规划区、县（市）人民政府所在地规划区的城市园林绿化规划、建设、保护与管理", .direct, "本条例", false⟩
theorem rule_69f5f8104f3f_2 (e : Evidence) :
    review check_69f5f8104f3f_2 e = expected check_69f5f8104f3f_2 ↔ applies check_69f5f8104f3f_2 e :=
  conclusion_iff check_69f5f8104f3f_2 e
example : tests check_69f5f8104f3f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二条（节选）　本条例适用于本市市区建成区和县（市）、上街区人民政府所在地建成区及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_6c397e3ba8c3_2 : Rule :=
  ⟨none, "本市市区建成区和县（市）、上街区人民政府所在地建成区及其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_6c397e3ba8c3_2 (e : Evidence) :
    review check_6c397e3ba8c3_2 e = expected check_6c397e3ba8c3_2 ↔ applies check_6c397e3ba8c3_2 e :=
  conclusion_iff check_6c397e3ba8c3_2 e
example : tests check_6c397e3ba8c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二条（节选）　在本市城市规划区内国有土地上从事房地产开发经营活动，实施房地产开发经营的监督管理，适用本条例。
直接适用与事项核对
-/
def check_5ff23682b654_2 : Rule :=
  ⟨some "在本市城市规划区内", "国有土地上从事房地产开发经营活动，实施房地产开发经营的监督管理", .direct, "本条例", false⟩
theorem rule_5ff23682b654_2 (e : Evidence) :
    review check_5ff23682b654_2 e = expected check_5ff23682b654_2 ↔ applies check_5ff23682b654_2 e :=
  conclusion_iff check_5ff23682b654_2 e
example : tests check_5ff23682b654_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三条（节选）　本市市辖各区范围内市政工程设施的管理，适用本条例。
直接适用与事项核对
-/
def check_dacd27a390c5_3 : Rule :=
  ⟨none, "本市市辖各区范围内市政工程设施的管理", .direct, "本条例", false⟩
theorem rule_dacd27a390c5_3 (e : Evidence) :
    review check_dacd27a390c5_3 e = expected check_dacd27a390c5_3 ↔ applies check_dacd27a390c5_3 e :=
  conclusion_iff check_dacd27a390c5_3 e
example : tests check_dacd27a390c5_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第六十一条（节选）　本市各县（市）城区、建制镇、工矿区、风景名胜区范围内的市政工程设施管理工作，可参照本条例执行。
可选参照与事项核对
-/
def check_dacd27a390c5_61 : Rule :=
  ⟨none, "本市各县（市）城区、建制镇、工矿区、风景名胜区范围内的市政工程设施管理工作", .optional, "本条例执行", false⟩
theorem rule_dacd27a390c5_61 (e : Evidence) :
    review check_dacd27a390c5_61 e = expected check_dacd27a390c5_61 ↔ applies check_dacd27a390c5_61 e :=
  conclusion_iff check_dacd27a390c5_61 e
example : tests check_dacd27a390c5_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第五十条（节选）　郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区的建筑市场管理，适用本条例。
直接适用与事项核对
-/
def check_3cff60a6dfe5_50 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区的建筑市场管理", .direct, "本条例", false⟩
theorem rule_3cff60a6dfe5_50 (e : Evidence) :
    review check_3cff60a6dfe5_50 e = expected check_3cff60a6dfe5_50 ↔ applies check_3cff60a6dfe5_50 e :=
  conclusion_iff check_3cff60a6dfe5_50 e
example : tests check_3cff60a6dfe5_50 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第四十八条（节选）　郑州航空港经济综合实验区、国家郑州高新技术产业开发区、国家郑州经济技术开发区、郑东新区建设工程施工安全管理，适用本条例。
直接适用与事项核对
-/
def check_679eae8673c3_48 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、国家郑州高新技术产业开发区、国家郑州经济技术开发区、郑东新区建设工程施工安全管理", .direct, "本条例", false⟩
theorem rule_679eae8673c3_48 (e : Evidence) :
    review check_679eae8673c3_48 e = expected check_679eae8673c3_48 ↔ applies check_679eae8673c3_48 e :=
  conclusion_iff check_679eae8673c3_48 e
example : tests check_679eae8673c3_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二条（节选）　本条例适用于本市市区建成区和县（市）、上街区人民政府所在地建成区及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_f317c6cba3f7_2 : Rule :=
  ⟨none, "本市市区建成区和县（市）、上街区人民政府所在地建成区及其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_f317c6cba3f7_2 (e : Evidence) :
    review check_f317c6cba3f7_2 e = expected check_f317c6cba3f7_2 ↔ applies check_f317c6cba3f7_2 e :=
  conclusion_iff check_f317c6cba3f7_2 e
example : tests check_f317c6cba3f7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第四十一条（节选）　郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域范围内户外广告和招牌的监督管理，适用本条例。
直接适用与事项核对
-/
def check_f317c6cba3f7_41 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域范围内户外广告和招牌的监督管理", .direct, "本条例", false⟩
theorem rule_f317c6cba3f7_41 (e : Evidence) :
    review check_f317c6cba3f7_41 e = expected check_f317c6cba3f7_41 ↔ applies check_f317c6cba3f7_41 e :=
  conclusion_iff check_f317c6cba3f7_41 e
example : tests check_f317c6cba3f7_41 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第五十一条（节选）　郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域的房屋使用安全管理，适用本条例。
直接适用与事项核对
-/
def check_46296775661d_51 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域的房屋使用安全管理", .direct, "本条例", false⟩
theorem rule_46296775661d_51 (e : Evidence) :
    review check_46296775661d_51 e = expected check_46296775661d_51 ↔ applies check_46296775661d_51 e :=
  conclusion_iff check_46296775661d_51 e
example : tests check_46296775661d_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十八条（节选）　郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域内文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_e743afd45c70_48 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域内文明行为促进工作", .direct, "本条例", false⟩
theorem rule_e743afd45c70_48 (e : Evidence) :
    review check_e743afd45c70_48 e = expected check_e743afd45c70_48 ↔ applies check_e743afd45c70_48 e :=
  conclusion_iff check_e743afd45c70_48 e
example : tests check_e743afd45c70_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三条（节选）　专业从事农业机械维修的站（点）的管理，不适用本条例。
排除适用与事项核对
-/
def check_cb80a7714523_3 : Rule :=
  ⟨none, "专业从事农业机械维修的站（点）的管理", .exclude, "本条例", false⟩
theorem rule_cb80a7714523_3 (e : Evidence) :
    review check_cb80a7714523_3 e = expected check_cb80a7714523_3 ↔ applies check_cb80a7714523_3 e :=
  conclusion_iff check_cb80a7714523_3 e
example : tests check_cb80a7714523_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第四十四条（节选）　机动车非经营性维修活动的管理，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_cb80a7714523_44 : Rule :=
  ⟨none, "机动车非经营性维修活动的管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_cb80a7714523_44 (e : Evidence) :
    review check_cb80a7714523_44 e = expected check_cb80a7714523_44 ↔ applies check_cb80a7714523_44 e :=
  conclusion_iff check_cb80a7714523_44 e
example : tests check_cb80a7714523_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第四条（节选）　市、县（市、区）涉案物品价格鉴证活动，适用本条例。
直接适用与事项核对
-/
def check_0db41c3d6b38_4 : Rule :=
  ⟨none, "市、县（市、区）涉案物品价格鉴证活动", .direct, "本条例", false⟩
theorem rule_0db41c3d6b38_4 (e : Evidence) :
    review check_0db41c3d6b38_4 e = expected check_0db41c3d6b38_4 ↔ applies check_0db41c3d6b38_4 e :=
  conclusion_iff check_0db41c3d6b38_4 e
example : tests check_0db41c3d6b38_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第四十四条（节选）　郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域的湿地保护，适用本条例。
直接适用与事项核对
-/
def check_2f7b9219ebfa_44 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑州高新技术产业开发区、郑州经济技术开发区、郑东新区等区域的湿地保护", .direct, "本条例", false⟩
theorem rule_2f7b9219ebfa_44 (e : Evidence) :
    review check_2f7b9219ebfa_44 e = expected check_2f7b9219ebfa_44 ↔ applies check_2f7b9219ebfa_44 e :=
  conclusion_iff check_2f7b9219ebfa_44 e
example : tests check_2f7b9219ebfa_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第八条（节选）　本市的各级国家机关和本行政区域内的企业事业组织、社会团体、个人的科学技术投入及管理活动，均适用本条例。
直接适用与事项核对
-/
def check_f1bcee1d83e9_8 : Rule :=
  ⟨none, "本市的各级国家机关和本行政区域内的企业事业组织、社会团体、个人的科学技术投入及管理活动", .direct, "本条例", false⟩
theorem rule_f1bcee1d83e9_8 (e : Evidence) :
    review check_f1bcee1d83e9_8 e = expected check_f1bcee1d83e9_8 ↔ applies check_f1bcee1d83e9_8 e :=
  conclusion_iff check_f1bcee1d83e9_8 e
example : tests check_f1bcee1d83e9_8 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第二条（节选）　本市市区范围内的客运行为及其管理活动，适用本规定。
直接适用与事项核对
-/
def check_655318b15074_2 : Rule :=
  ⟨some "本市市区范围内", "的客运行为及其管理活动", .direct, "本规定", false⟩
theorem rule_655318b15074_2 (e : Evidence) :
    review check_655318b15074_2 e = expected check_655318b15074_2 ↔ applies check_655318b15074_2 e :=
  conclusion_iff check_655318b15074_2 e
example : tests check_655318b15074_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第十五条（节选）　县（市）、上街区范围内的客运行为及其管理活动，参照本规定执行。
参照执行与事项核对
-/
def check_655318b15074_15 : Rule :=
  ⟨none, "县（市）、上街区范围内的客运行为及其管理活动", .byReference, "本规定执行", false⟩
theorem rule_655318b15074_15 (e : Evidence) :
    review check_655318b15074_15 e = expected check_655318b15074_15 ↔ applies check_655318b15074_15 e :=
  conclusion_iff check_655318b15074_15 e
example : tests check_655318b15074_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二条（节选）　本市行政区域内贾鲁河流域水生态保护、水灾害防治、文化保护传承、区域协同，贾鲁河干流区域的规划建设及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_630ed554cab9_2 : Rule :=
  ⟨some "本市行政区域内", "贾鲁河流域水生态保护、水灾害防治、文化保护传承、区域协同，贾鲁河干流区域的规划建设及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_630ed554cab9_2 (e : Evidence) :
    review check_630ed554cab9_2 e = expected check_630ed554cab9_2 ↔ applies check_630ed554cab9_2 e :=
  conclusion_iff check_630ed554cab9_2 e
example : tests check_630ed554cab9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二条（节选）　郑韩故城遗址的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_bfe2488d6c84_2 : Rule :=
  ⟨none, "郑韩故城遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_bfe2488d6c84_2 (e : Evidence) :
    review check_bfe2488d6c84_2 e = expected check_bfe2488d6c84_2 ↔ applies check_bfe2488d6c84_2 e :=
  conclusion_iff check_bfe2488d6c84_2 e
example : tests check_bfe2488d6c84_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二条（节选）　文娱、体育活动，正常的宗教活动，传统的民间习俗活动，不适用本规定。
排除适用与事项核对
-/
def check_7acf1d803c0b_2 : Rule :=
  ⟨none, "文娱、体育活动，正常的宗教活动，传统的民间习俗活动", .exclude, "本规定", false⟩
theorem rule_7acf1d803c0b_2 (e : Evidence) :
    review check_7acf1d803c0b_2 e = expected check_7acf1d803c0b_2 ↔ applies check_7acf1d803c0b_2 e :=
  conclusion_iff check_7acf1d803c0b_2 e
example : tests check_7acf1d803c0b_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
