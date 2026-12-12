import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二条（节选）　苏州国家历史文化名城保护范围内的文物、苏州园林、古建筑、古城墙、古树名木、吴文化地名和非物质文化遗产等的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f0485f73fb01_2 : Rule := ⟨"苏州国家历史文化名城保护范围内的文物、苏州园林、古建筑、古城墙、古树名木、吴文化地名和非物质文化遗产等的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_f0485f73fb01_2 (e : Evidence) :
    review check_f0485f73fb01_2 e = .refer ↔ directs check_f0485f73fb01_2 e :=
  refer_iff check_f0485f73fb01_2 e
example : tests check_f0485f73fb01_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二条（节选）　军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_62377885dc7e_2 : Rule := ⟨"军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_62377885dc7e_2 (e : Evidence) :
    review check_62377885dc7e_2 e = .refer ↔ directs check_62377885dc7e_2 e :=
  refer_iff check_62377885dc7e_2 e
example : tests check_62377885dc7e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第四十条（节选）　违反本条例规定，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_633b3e8c3d07_40 : Rule := ⟨"违反本条例规定，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_633b3e8c3d07_40 (e : Evidence) :
    review check_633b3e8c3d07_40 e = .refer ↔ directs check_633b3e8c3d07_40 e :=
  refer_iff check_633b3e8c3d07_40 e
example : tests check_633b3e8c3d07_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第二条（节选）　古城墙已公布为文物保护单位、控制保护建筑，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1c723a84d3c9_2 : Rule := ⟨"古城墙已公布为文物保护单位、控制保护建筑，", "法律、法规", "另有规定", .alternative⟩
theorem rule_1c723a84d3c9_2 (e : Evidence) :
    review check_1c723a84d3c9_2 e = .refer ↔ directs check_1c723a84d3c9_2 e :=
  refer_iff check_1c723a84d3c9_2 e
example : tests check_1c723a84d3c9_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第二条（节选）　法律、法规对不可移动文物已有规定的，从其规定。
已有规定转致核对
-/
def check_f7da12695197_2 : Rule := ⟨"", "法律、法规对不可移动文物", "已有规定", .existing⟩
theorem rule_f7da12695197_2 (e : Evidence) :
    review check_f7da12695197_2 e = .refer ↔ directs check_f7da12695197_2 e :=
  refer_iff check_f7da12695197_2 e
example : tests check_f7da12695197_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第三十六条（节选）　违反本条例规定，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_9df9532956e3_36 : Rule := ⟨"违反本条例规定，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_9df9532956e3_36 (e : Evidence) :
    review check_9df9532956e3_36 e = .refer ↔ directs check_9df9532956e3_36 e :=
  refer_iff check_9df9532956e3_36 e
example : tests check_9df9532956e3_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十四条（节选）　违反本办法，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_2e2051e25932_24 : Rule := ⟨"违反本办法，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_2e2051e25932_24 (e : Evidence) :
    review check_2e2051e25932_24 e = .refer ↔ directs check_2e2051e25932_24 e :=
  refer_iff check_2e2051e25932_24 e
example : tests check_2e2051e25932_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三条（节选）　城市供水、排水、防洪等设施的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_8cac99031325_3 : Rule := ⟨"城市供水、排水、防洪等设施的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_8cac99031325_3 (e : Evidence) :
    review check_8cac99031325_3 e = .refer ↔ directs check_8cac99031325_3 e :=
  refer_iff check_8cac99031325_3 e
example : tests check_8cac99031325_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二条（节选）　法律、法规对农业生产排水和工业污水集中处理另有规定的，从其规定。
另有规定转致核对
-/
def check_6104692c48a8_2 : Rule := ⟨"", "法律、法规对农业生产排水和工业污水集中处理", "另有规定", .alternative⟩
theorem rule_6104692c48a8_2 (e : Evidence) :
    review check_6104692c48a8_2 e = .refer ↔ directs check_6104692c48a8_2 e :=
  refer_iff check_6104692c48a8_2 e
example : tests check_6104692c48a8_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第四十二条（节选）　违反本条例规定实施不文明行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_92cac1c3cecb_42 : Rule := ⟨"违反本条例规定实施不文明行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_92cac1c3cecb_42 (e : Evidence) :
    review check_92cac1c3cecb_42 e = .refer ↔ directs check_92cac1c3cecb_42 e :=
  refer_iff check_92cac1c3cecb_42 e
example : tests check_92cac1c3cecb_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二条（节选）　本市行政区域内长江、太湖、阳澄湖和水路交通运输的管理，以及历史文化名城、名镇、名村和历史街区内的河道管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_11feb2690c8f_2 : Rule := ⟨"本市行政区域内长江、太湖、阳澄湖和水路交通运输的管理，以及历史文化名城、名镇、名村和历史街区内的河道管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_11feb2690c8f_2 (e : Evidence) :
    review check_11feb2690c8f_2 e = .refer ↔ directs check_11feb2690c8f_2 e :=
  refer_iff check_11feb2690c8f_2 e
example : tests check_11feb2690c8f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二条（节选）　国家和省对铁路、林业、港口、船舶运输等方面的消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_cc9c866624d6_2 : Rule := ⟨"", "国家和省对铁路、林业、港口、船舶运输等方面的消防工作", "另有规定", .alternative⟩
theorem rule_cc9c866624d6_2 (e : Evidence) :
    review check_cc9c866624d6_2 e = .refer ↔ directs check_cc9c866624d6_2 e :=
  refer_iff check_cc9c866624d6_2 e
example : tests check_cc9c866624d6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第八条（节选）　法律、法规对生态补偿范围另有规定的，从其规定。
另有规定转致核对
-/
def check_e4caa582a66f_8 : Rule := ⟨"", "法律、法规对生态补偿范围", "另有规定", .alternative⟩
theorem rule_e4caa582a66f_8 (e : Evidence) :
    review check_e4caa582a66f_8 e = .refer ↔ directs check_e4caa582a66f_8 e :=
  refer_iff check_e4caa582a66f_8 e
example : tests check_e4caa582a66f_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二条（节选）　在本市行政区域内与外省、市相连的轨道交通的规划、建设、运营及其相关管理活动，国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_b805f67a0e0e_2 : Rule := ⟨"在本市行政区域内与外省、市相连的轨道交通的规划、建设、运营及其相关管理活动，", "国家和省", "另有规定", .alternative⟩
theorem rule_b805f67a0e0e_2 (e : Evidence) :
    review check_b805f67a0e0e_2 e = .refer ↔ directs check_b805f67a0e0e_2 e :=
  refer_iff check_b805f67a0e0e_2 e
example : tests check_b805f67a0e0e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
