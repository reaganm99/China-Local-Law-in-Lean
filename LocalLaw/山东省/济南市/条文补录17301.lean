import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二条（节选）　本条例所称12345市民服务热线（以下简称市民服务热线），是指市人民政府设立的由电话12345、市长信箱、手机短信、手机客户端、微博、微信等方式组成的专门受理热线事项的公共服务平台。
地方用语在完整释义下的个案归类
-/
def check_55188a4fd589_2 : Rule :=
  ⟨"12345市民服务热线（以下简称市民服务热线）", "市人民政府设立的由电话12345、市长信箱、手机短信、手机客户端、微博、微信等方式组成的专门受理热线事项的公共服务平台"⟩
theorem rule_55188a4fd589_2 (e : Review) :
    assess check_55188a4fd589_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_55188a4fd589_2.term = .yes ∧
      ((e.description check_55188a4fd589_2.meaning = .yes ∧ e.usage check_55188a4fd589_2.term = .no) ∨
       (e.description check_55188a4fd589_2.meaning = .no ∧ e.usage check_55188a4fd589_2.term = .yes)) :=
  conflict_iff check_55188a4fd589_2 e
example : tests check_55188a4fd589_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第六十四条（节选）　本条例所称城市轨道交通设施是指投入运营的土建设施及附属软硬件监测设备，包括桥梁、隧道、轨道、路基、车站、控制中心和车辆基地等。
地方用语在完整释义下的个案归类
-/
def check_43b306a64e48_64 : Rule :=
  ⟨"城市轨道交通设施", "投入运营的土建设施及附属软硬件监测设备，包括桥梁、隧道、轨道、路基、车站、控制中心和车辆基地等"⟩
theorem rule_43b306a64e48_64 (e : Review) :
    assess check_43b306a64e48_64 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_43b306a64e48_64.term = .yes ∧
      ((e.description check_43b306a64e48_64.meaning = .yes ∧ e.usage check_43b306a64e48_64.term = .no) ∨
       (e.description check_43b306a64e48_64.meaning = .no ∧ e.usage check_43b306a64e48_64.term = .yes)) :=
  conflict_iff check_43b306a64e48_64 e
example : tests check_43b306a64e48_64 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第八条（节选）　本条例所称数字基础设施，是指以信息技术为支撑、以信息网络为基础，为经济、社会发展及居民生活提供感知、传输、存储、计算及融合应用等基础性信息服务的公共设施体系，主要包括通信网络基础设施、算力基础设施、新技术基础设施、融合应用基础设施、信息安全基础设施等。
地方用语在完整释义下的个案归类
-/
def check_bc4d8377eac5_8 : Rule :=
  ⟨"数字基础设施", "以信息技术为支撑、以信息网络为基础，为经济、社会发展及居民生活提供感知、传输、存储、计算及融合应用等基础性信息服务的公共设施体系，主要包括通信网络基础设施、算力基础设施、新技术基础设施、融合应用基础设施、信息安全基础设施等"⟩
theorem rule_bc4d8377eac5_8 (e : Review) :
    assess check_bc4d8377eac5_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc4d8377eac5_8.term = .yes ∧
      ((e.description check_bc4d8377eac5_8.meaning = .yes ∧ e.usage check_bc4d8377eac5_8.term = .no) ∨
       (e.description check_bc4d8377eac5_8.meaning = .no ∧ e.usage check_bc4d8377eac5_8.term = .yes)) :=
  conflict_iff check_bc4d8377eac5_8 e
example : tests check_bc4d8377eac5_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
