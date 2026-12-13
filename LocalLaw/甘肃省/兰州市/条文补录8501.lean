import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二条（节选）　本条例适用于兰州市皋兰县什川镇上车、长坡、南庄、北庄等村古梨树的保护、管理和利用活动。
直接适用与事项核对
-/
def check_452a65d7b3fd_2 : Rule :=
  ⟨none, "兰州市皋兰县什川镇上车、长坡、南庄、北庄等村古梨树的保护、管理和利用活动", .direct, "本条例", false⟩
theorem rule_452a65d7b3fd_2 (e : Evidence) :
    review check_452a65d7b3fd_2 e = expected check_452a65d7b3fd_2 ↔ applies check_452a65d7b3fd_2 e :=
  conclusion_iff check_452a65d7b3fd_2 e
example : tests check_452a65d7b3fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第十条（节选）　永登、榆中、皋兰县和红古区城镇重点公共绿地的保护和管理，可参照本规定执行。
可选参照与事项核对
-/
def check_e67948b6bf9f_10 : Rule :=
  ⟨none, "永登、榆中、皋兰县和红古区城镇重点公共绿地的保护和管理", .optional, "本规定执行", false⟩
theorem rule_e67948b6bf9f_10 (e : Evidence) :
    review check_e67948b6bf9f_10 e = expected check_e67948b6bf9f_10 ↔ applies check_e67948b6bf9f_10 e :=
  conclusion_iff check_e67948b6bf9f_10 e
example : tests check_e67948b6bf9f_10 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二条（节选）　本办法适用于本市城市规划区和建制镇规划区的园林绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_ea376b4fdee0_2 : Rule :=
  ⟨none, "本市城市规划区和建制镇规划区的园林绿化规划、建设、保护和管理", .direct, "本办法", false⟩
theorem rule_ea376b4fdee0_2 (e : Evidence) :
    review check_ea376b4fdee0_2 e = expected check_ea376b4fdee0_2 ↔ applies check_ea376b4fdee0_2 e :=
  conclusion_iff check_ea376b4fdee0_2 e
example : tests check_ea376b4fdee0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二条（节选）　本办法适用于本市市区、县（区）人民政府所在地城区及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_1fa8fa7fea79_2 : Rule :=
  ⟨none, "本市市区、县（区）人民政府所在地城区及其他实行城市化管理的区域", .direct, "本办法", false⟩
theorem rule_1fa8fa7fea79_2 (e : Evidence) :
    review check_1fa8fa7fea79_2 e = expected check_1fa8fa7fea79_2 ↔ applies check_1fa8fa7fea79_2 e :=
  conclusion_iff check_1fa8fa7fea79_2 e
example : tests check_1fa8fa7fea79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二条（节选）　黄河兰州段内航道、航道设施和与通航有关设施的规划、建设、养护、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_4f5ac9f18c67_2 : Rule :=
  ⟨none, "黄河兰州段内航道、航道设施和与通航有关设施的规划、建设、养护、管理等活动", .direct, "本条例", false⟩
theorem rule_4f5ac9f18c67_2 (e : Evidence) :
    review check_4f5ac9f18c67_2 e = expected check_4f5ac9f18c67_2 ↔ applies check_4f5ac9f18c67_2 e :=
  conclusion_iff check_4f5ac9f18c67_2 e
example : tests check_4f5ac9f18c67_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第五十三条（节选）　大景区管理机构管理的白塔山公园、兰州碑林、小西湖公园等其他区域的保护管理参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_02bf2fd9aeaf_53 : Rule :=
  ⟨none, "大景区管理机构管理的白塔山公园、兰州碑林、小西湖公园等其他区域的保护管理", .byReference, "本条例的有关规定执行", true⟩
theorem rule_02bf2fd9aeaf_53 (e : Evidence) :
    review check_02bf2fd9aeaf_53 e = expected check_02bf2fd9aeaf_53 ↔ applies check_02bf2fd9aeaf_53 e :=
  conclusion_iff check_02bf2fd9aeaf_53 e
example : tests check_02bf2fd9aeaf_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二条（节选）　本条例适用于高新区及其所属园区的组织和个人。
直接适用与事项核对
-/
def check_946244cafcce_2 : Rule :=
  ⟨none, "高新区及其所属园区的组织和个人", .direct, "本条例", false⟩
theorem rule_946244cafcce_2 (e : Evidence) :
    review check_946244cafcce_2 e = expected check_946244cafcce_2 ↔ applies check_946244cafcce_2 e :=
  conclusion_iff check_946244cafcce_2 e
example : tests check_946244cafcce_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
