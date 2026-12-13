import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第四十二条（节选）　政府设立的科学技术研究开发机构、高等学校违反本条例，未对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的，由主管机关责令限期改正；
责令限期改正事项核对
-/
def check_e048484a5eee_42 : Rule :=
  ⟨"政府设立的科学技术研究开发机构、高等学校违反本条例，未对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的", "主管机关", "改正", .deadline⟩
theorem rule_e048484a5eee_42 (e : Evidence) :
    review check_e048484a5eee_42 e = .matched ↔ confirmed check_e048484a5eee_42 e :=
  matched_iff check_e048484a5eee_42 e
example : tests check_e048484a5eee_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十九条（节选）　被审计单位违反本条例规定，拒绝或者拖延提供与审计事项有关的资料或者拒绝、阻碍检查的，由县级农业行政主管部门或者乡（镇）人民政府责令其改正，
责令改正事项核对
-/
def check_7333a7e5c99c_19 : Rule :=
  ⟨"被审计单位违反本条例规定，拒绝或者拖延提供与审计事项有关的资料或者拒绝、阻碍检查的", "县级农业行政主管部门或者乡（镇）人民政府", "其改正", .unspecified⟩
theorem rule_7333a7e5c99c_19 (e : Evidence) :
    review check_7333a7e5c99c_19 e = .matched ↔ confirmed check_7333a7e5c99c_19 e :=
  matched_iff check_7333a7e5c99c_19 e
example : tests check_7333a7e5c99c_19 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第四十六条（节选）　违反本条例规定，生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门，在固体废物污染防治工作中，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，
责令改正事项核对
-/
def check_0655d78b77ae_46 : Rule :=
  ⟨"违反本条例规定，生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门，在固体废物污染防治工作中，滥用职权、玩忽职守、徇私舞弊的", "本级人民政府或者上级人民政府有关部门", "改正", .unspecified⟩
theorem rule_0655d78b77ae_46 (e : Evidence) :
    review check_0655d78b77ae_46 e = .matched ↔ confirmed check_0655d78b77ae_46 e :=
  matched_iff check_0655d78b77ae_46 e
example : tests check_0655d78b77ae_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十二条（节选）　违反本办法第十七条第一款、第二款规定，不履行土地复垦义务或者不组织土地复垦的，由上级主管部门或者有关机关责令改正，
责令改正事项核对
-/
def check_f44f060c38a5_32 : Rule :=
  ⟨"违反本办法第十七条第一款、第二款规定，不履行土地复垦义务或者不组织土地复垦的", "上级主管部门或者有关机关", "改正", .unspecified⟩
theorem rule_f44f060c38a5_32 (e : Evidence) :
    review check_f44f060c38a5_32 e = .matched ↔ confirmed check_f44f060c38a5_32 e :=
  matched_iff check_f44f060c38a5_32 e
example : tests check_f44f060c38a5_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十四条（节选）　违反本条例规定，被审计单位负责人拒绝对本单位提供资料的真实性和完整性作出书面承诺的，由审计机关责令改正，
责令改正事项核对
-/
def check_a35c85e95ada_44 : Rule :=
  ⟨"违反本条例规定，被审计单位负责人拒绝对本单位提供资料的真实性和完整性作出书面承诺的", "审计机关", "改正", .unspecified⟩
theorem rule_a35c85e95ada_44 (e : Evidence) :
    review check_a35c85e95ada_44 e = .matched ↔ confirmed check_a35c85e95ada_44 e :=
  matched_iff check_a35c85e95ada_44 e
example : tests check_a35c85e95ada_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十五条（节选）　违反本条例规定，被调查单位和个人不配合审计机关调查的，由审计机关责令改正，
责令改正事项核对
-/
def check_a35c85e95ada_45 : Rule :=
  ⟨"违反本条例规定，被调查单位和个人不配合审计机关调查的", "审计机关", "改正", .unspecified⟩
theorem rule_a35c85e95ada_45 (e : Evidence) :
    review check_a35c85e95ada_45 e = .matched ↔ confirmed check_a35c85e95ada_45 e :=
  matched_iff check_a35c85e95ada_45 e
example : tests check_a35c85e95ada_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
