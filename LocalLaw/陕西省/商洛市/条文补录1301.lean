import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第八条（节选）　禁止养犬区和重点限养区以外的区域为一般限养区。
直接禁止行为
-/
def check_2c9f7054c36e_8 : Rule := ⟨.direct, "", "", "养犬区和重点限养区以外的区域为一般限养区"⟩
theorem rule_2c9f7054c36e_8 (e : Evidence) :
    review check_2c9f7054c36e_8 e = .conflict ↔ conflictFacts check_2c9f7054c36e_8 e :=
  conflict_iff check_2c9f7054c36e_8 e
example : tests check_2c9f7054c36e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第九条（节选）　禁止饲养烈性犬、大型犬名录及图样由市公安机关会同市农业农村部门确定并向社会公布。
直接禁止行为
-/
def check_2c9f7054c36e_9 : Rule := ⟨.direct, "", "", "饲养烈性犬、大型犬名录及图样由市公安机关会同市农业农村部门确定并向社会公布"⟩
theorem rule_2c9f7054c36e_9 (e : Evidence) :
    review check_2c9f7054c36e_9 e = .conflict ↔ conflictFacts check_2c9f7054c36e_9 e :=
  conflict_iff check_2c9f7054c36e_9 e
example : tests check_2c9f7054c36e_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十三条（节选）　在雨水、污水分流控制区内，新建、改建建设工程不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_25738959af5e_13 : Rule := ⟨.direct, "在雨水、污水分流控制区内，新建、改建建设工程", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_25738959af5e_13 (e : Evidence) :
    review check_25738959af5e_13 e = .conflict ↔ conflictFacts check_25738959af5e_13 e :=
  conflict_iff check_25738959af5e_13 e
example : tests check_25738959af5e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十条（节选）　在实施雨水、污水分流控制区内，排水户不得将污水直接排入雨水管网。
直接禁止行为
-/
def check_25738959af5e_20 : Rule := ⟨.direct, "在实施雨水、污水分流控制区内，排水户", "", "将污水直接排入雨水管网"⟩
theorem rule_25738959af5e_20 (e : Evidence) :
    review check_25738959af5e_20 e = .conflict ↔ conflictFacts check_25738959af5e_20 e :=
  conflict_iff check_25738959af5e_20 e
example : tests check_25738959af5e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十条（节选）　在高污染燃料禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_b5e6b62656eb_20 : Rule := ⟨.direct, "在高污染燃料禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_b5e6b62656eb_20 (e : Evidence) :
    review check_b5e6b62656eb_20 e = .conflict ↔ conflictFacts check_b5e6b62656eb_20 e :=
  conflict_iff check_b5e6b62656eb_20 e
example : tests check_b5e6b62656eb_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十一条（节选）　在城市集中供热管网覆盖的区域，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_b5e6b62656eb_21 : Rule := ⟨.direct, "在城市集中供热管网覆盖的区域，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_b5e6b62656eb_21 (e : Evidence) :
    review check_b5e6b62656eb_21 e = .conflict ↔ conflictFacts check_b5e6b62656eb_21 e :=
  conflict_iff check_b5e6b62656eb_21 e
example : tests check_b5e6b62656eb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十九条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_b5e6b62656eb_29 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_b5e6b62656eb_29 (e : Evidence) :
    review check_b5e6b62656eb_29 e = .conflict ↔ conflictFacts check_b5e6b62656eb_29 e :=
  conflict_iff check_b5e6b62656eb_29 e
example : tests check_b5e6b62656eb_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四十三条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_b5e6b62656eb_43 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_b5e6b62656eb_43 (e : Evidence) :
    review check_b5e6b62656eb_43 e = .conflict ↔ conflictFacts check_b5e6b62656eb_43 e :=
  conflict_iff check_b5e6b62656eb_43 e
example : tests check_b5e6b62656eb_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四十四条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_b5e6b62656eb_44 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_b5e6b62656eb_44 (e : Evidence) :
    review check_b5e6b62656eb_44 e = .conflict ↔ conflictFacts check_b5e6b62656eb_44 e :=
  conflict_iff check_b5e6b62656eb_44 e
example : tests check_b5e6b62656eb_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四十七条（节选）　禁止在街头路口、机动车道、非机动车道、绿化带、人行道两侧和公共广场焚烧纸钱及其他祭祀用品。
直接禁止行为
-/
def check_b5e6b62656eb_47 : Rule := ⟨.direct, "", "", "在街头路口、机动车道、非机动车道、绿化带、人行道两侧和公共广场焚烧纸钱及其他祭祀用品"⟩
theorem rule_b5e6b62656eb_47 (e : Evidence) :
    review check_b5e6b62656eb_47 e = .conflict ↔ conflictFacts check_b5e6b62656eb_47 e :=
  conflict_iff check_b5e6b62656eb_47 e
example : tests check_b5e6b62656eb_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
