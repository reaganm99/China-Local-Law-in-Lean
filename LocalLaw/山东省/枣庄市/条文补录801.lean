import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三条（节选）　学校周边环境管理工作坚持政府负责、社会协同、公众参与、综合治理的原则。
直接负责事项
-/
def check_97450335b7fc_3 : Rule := ⟨.direct, "学校周边环境管理工作坚持政府", "、社会协同、公众参与、综合治理的原则"⟩
theorem rule_97450335b7fc_3 (x : Record) :
    assess check_97450335b7fc_3 x = .missing ↔
      x.inScope check_97450335b7fc_3.office check_97450335b7fc_3.matter = .yes ∧
      allocation check_97450335b7fc_3 x = .yes ∧ x.performed check_97450335b7fc_3.office check_97450335b7fc_3.matter = .no :=
  missing_iff _ _
example : tests check_97450335b7fc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第五条（节选）　工业和信息化部门负责企业技术改造的指导、协调、服务和管理工作。
直接负责事项
-/
def check_0d83127593f6_5 : Rule := ⟨.direct, "工业和信息化部门", "企业技术改造的指导、协调、服务和管理工作"⟩
theorem rule_0d83127593f6_5 (x : Record) :
    assess check_0d83127593f6_5 x = .missing ↔
      x.inScope check_0d83127593f6_5.office check_0d83127593f6_5.matter = .yes ∧
      allocation check_0d83127593f6_5 x = .yes ∧ x.performed check_0d83127593f6_5.office check_0d83127593f6_5.matter = .no :=
  missing_iff _ _
example : tests check_0d83127593f6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第五条（节选）　市、区（市）住房和城乡建设部门负责本行政区域内传统村落保护和利用工作的指导、监督和管理。
直接负责事项
-/
def check_0d3a89d2005b_5 : Rule := ⟨.direct, "市、区（市）住房和城乡建设部门", "本行政区域内传统村落保护和利用工作的指导、监督和管理"⟩
theorem rule_0d3a89d2005b_5 (x : Record) :
    assess check_0d3a89d2005b_5 x = .missing ↔
      x.inScope check_0d3a89d2005b_5.office check_0d3a89d2005b_5.matter = .yes ∧
      allocation check_0d3a89d2005b_5 x = .yes ∧ x.performed check_0d3a89d2005b_5.office check_0d3a89d2005b_5.matter = .no :=
  missing_iff _ _
example : tests check_0d3a89d2005b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第六条（节选）　城市管理部门负责停车管理工作综合协调、监督指导以及城市道路路沿石以外公共区域的停车管理工作。
直接负责事项
-/
def check_69a74300a38c_6 : Rule := ⟨.direct, "城市管理部门", "停车管理工作综合协调、监督指导以及城市道路路沿石以外公共区域的停车管理工作"⟩
theorem rule_69a74300a38c_6 (x : Record) :
    assess check_69a74300a38c_6 x = .missing ↔
      x.inScope check_69a74300a38c_6.office check_69a74300a38c_6.matter = .yes ∧
      allocation check_69a74300a38c_6 x = .yes ∧ x.performed check_69a74300a38c_6.office check_69a74300a38c_6.matter = .no :=
  missing_iff _ _
example : tests check_69a74300a38c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五条（节选）　市交通运输主管部门负责全市农村公路建设、管理、养护、运营工作的监督和指导。
直接负责事项
-/
def check_896bd4a8338d_5 : Rule := ⟨.direct, "市交通运输主管部门", "全市农村公路建设、管理、养护、运营工作的监督和指导"⟩
theorem rule_896bd4a8338d_5 (x : Record) :
    assess check_896bd4a8338d_5 x = .missing ↔
      x.inScope check_896bd4a8338d_5.office check_896bd4a8338d_5.matter = .yes ∧
      allocation check_896bd4a8338d_5 x = .yes ∧ x.performed check_896bd4a8338d_5.office check_896bd4a8338d_5.matter = .no :=
  missing_iff _ _
example : tests check_896bd4a8338d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第五条（节选）　林业部门负责城市建成区以外的古树名木保护管理工作；
直接负责事项
-/
def check_2063620f0223_5 : Rule := ⟨.direct, "林业部门", "城市建成区以外的古树名木保护管理工作"⟩
theorem rule_2063620f0223_5 (x : Record) :
    assess check_2063620f0223_5 x = .missing ↔
      x.inScope check_2063620f0223_5.office check_2063620f0223_5.matter = .yes ∧
      allocation check_2063620f0223_5 x = .yes ∧ x.performed check_2063620f0223_5.office check_2063620f0223_5.matter = .no :=
  missing_iff _ _
example : tests check_2063620f0223_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第三条（节选）　区（市）城市园林绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_51c709f4ad2e_3 : Rule := ⟨.direct, "区（市）城市园林绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_51c709f4ad2e_3 (x : Record) :
    assess check_51c709f4ad2e_3 x = .missing ↔
      x.inScope check_51c709f4ad2e_3.office check_51c709f4ad2e_3.matter = .yes ∧
      allocation check_51c709f4ad2e_3 x = .yes ∧ x.performed check_51c709f4ad2e_3.office check_51c709f4ad2e_3.matter = .no :=
  missing_iff _ _
example : tests check_51c709f4ad2e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第五条（节选）　文化和旅游部门负责大运河文化遗产保护、传承和利用的统筹协调、组织推进、监督管理工作。
直接负责事项
-/
def check_fbddfb168f8a_5 : Rule := ⟨.direct, "文化和旅游部门", "大运河文化遗产保护、传承和利用的统筹协调、组织推进、监督管理工作"⟩
theorem rule_fbddfb168f8a_5 (x : Record) :
    assess check_fbddfb168f8a_5 x = .missing ↔
      x.inScope check_fbddfb168f8a_5.office check_fbddfb168f8a_5.matter = .yes ∧
      allocation check_fbddfb168f8a_5 x = .yes ∧ x.performed check_fbddfb168f8a_5.office check_fbddfb168f8a_5.matter = .no :=
  missing_iff _ _
example : tests check_fbddfb168f8a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第五条（节选）　国土资源部门负责本辖区内山体保护的监督管理工作。
直接负责事项
-/
def check_0970d1bafc92_5 : Rule := ⟨.direct, "国土资源部门", "本辖区内山体保护的监督管理工作"⟩
theorem rule_0970d1bafc92_5 (x : Record) :
    assess check_0970d1bafc92_5 x = .missing ↔
      x.inScope check_0970d1bafc92_5.office check_0970d1bafc92_5.matter = .yes ∧
      allocation check_0970d1bafc92_5 x = .yes ∧ x.performed check_0970d1bafc92_5.office check_0970d1bafc92_5.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十三条（节选）　国土资源部门负责查处在山体保护范围内违法采石、采矿、采砂、取土等破坏山体的行为。
直接负责事项
-/
def check_0970d1bafc92_33 : Rule := ⟨.direct, "国土资源部门", "查处在山体保护范围内违法采石、采矿、采砂、取土等破坏山体的行为"⟩
theorem rule_0970d1bafc92_33 (x : Record) :
    assess check_0970d1bafc92_33 x = .missing ↔
      x.inScope check_0970d1bafc92_33.office check_0970d1bafc92_33.matter = .yes ∧
      allocation check_0970d1bafc92_33 x = .yes ∧ x.performed check_0970d1bafc92_33.office check_0970d1bafc92_33.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十四条（节选）　林业部门负责查处在山体保护范围内破坏林地和盗伐、滥伐林木等行为。
直接负责事项
-/
def check_0970d1bafc92_34 : Rule := ⟨.direct, "林业部门", "查处在山体保护范围内破坏林地和盗伐、滥伐林木等行为"⟩
theorem rule_0970d1bafc92_34 (x : Record) :
    assess check_0970d1bafc92_34 x = .missing ↔
      x.inScope check_0970d1bafc92_34.office check_0970d1bafc92_34.matter = .yes ∧
      allocation check_0970d1bafc92_34 x = .yes ∧ x.performed check_0970d1bafc92_34.office check_0970d1bafc92_34.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十五条（节选）　水利渔业部门负责查处在山体保护范围内违法开垦山地造成水土流失等行为。
直接负责事项
-/
def check_0970d1bafc92_35 : Rule := ⟨.direct, "水利渔业部门", "查处在山体保护范围内违法开垦山地造成水土流失等行为"⟩
theorem rule_0970d1bafc92_35 (x : Record) :
    assess check_0970d1bafc92_35 x = .missing ↔
      x.inScope check_0970d1bafc92_35.office check_0970d1bafc92_35.matter = .yes ∧
      allocation check_0970d1bafc92_35 x = .yes ∧ x.performed check_0970d1bafc92_35.office check_0970d1bafc92_35.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十六条（节选）　环境保护部门负责查处在山体保护范围内倾倒、堆放、填埋工业固体废物和危险废物等行为。
直接负责事项
-/
def check_0970d1bafc92_36 : Rule := ⟨.direct, "环境保护部门", "查处在山体保护范围内倾倒、堆放、填埋工业固体废物和危险废物等行为"⟩
theorem rule_0970d1bafc92_36 (x : Record) :
    assess check_0970d1bafc92_36 x = .missing ↔
      x.inScope check_0970d1bafc92_36.office check_0970d1bafc92_36.matter = .yes ∧
      allocation check_0970d1bafc92_36 x = .yes ∧ x.performed check_0970d1bafc92_36.office check_0970d1bafc92_36.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十八条（节选）　民政部门负责查处在山体保护范围内违法新建、扩建墓地等行为。
直接负责事项
-/
def check_0970d1bafc92_38 : Rule := ⟨.direct, "民政部门", "查处在山体保护范围内违法新建、扩建墓地等行为"⟩
theorem rule_0970d1bafc92_38 (x : Record) :
    assess check_0970d1bafc92_38 x = .missing ↔
      x.inScope check_0970d1bafc92_38.office check_0970d1bafc92_38.matter = .yes ∧
      allocation check_0970d1bafc92_38 x = .yes ∧ x.performed check_0970d1bafc92_38.office check_0970d1bafc92_38.matter = .no :=
  missing_iff _ _
example : tests check_0970d1bafc92_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第五条（节选）　市、区（市）精神文明建设工作机构负责本行政区域内文明行为促进工作的组织协调和督促落实。
直接负责事项
-/
def check_47f0f1481999_5 : Rule := ⟨.direct, "市、区（市）精神文明建设工作机构", "本行政区域内文明行为促进工作的组织协调和督促落实"⟩
theorem rule_47f0f1481999_5 (x : Record) :
    assess check_47f0f1481999_5 x = .missing ↔
      x.inScope check_47f0f1481999_5.office check_47f0f1481999_5.matter = .yes ∧
      allocation check_47f0f1481999_5 x = .yes ∧ x.performed check_47f0f1481999_5.office check_47f0f1481999_5.matter = .no :=
  missing_iff _ _
example : tests check_47f0f1481999_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4
原文节选
第二条（节选）　公安机关负责烟花爆竹燃放的公共安全管理。
直接负责事项
-/
def check_760de2ef270d_2 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的公共安全管理"⟩
theorem rule_760de2ef270d_2 (x : Record) :
    assess check_760de2ef270d_2 x = .missing ↔
      x.inScope check_760de2ef270d_2.office check_760de2ef270d_2.matter = .yes ∧
      allocation check_760de2ef270d_2 x = .yes ∧ x.performed check_760de2ef270d_2.office check_760de2ef270d_2.matter = .no :=
  missing_iff _ _
example : tests check_760de2ef270d_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第五条（节选）　公安机关负责查处涉及燃气、燃气设施等方面的违法行为。
直接负责事项
-/
def check_82a418a2be96_5 : Rule := ⟨.direct, "公安机关", "查处涉及燃气、燃气设施等方面的违法行为"⟩
theorem rule_82a418a2be96_5 (x : Record) :
    assess check_82a418a2be96_5 x = .missing ↔
      x.inScope check_82a418a2be96_5.office check_82a418a2be96_5.matter = .yes ∧
      allocation check_82a418a2be96_5 x = .yes ∧ x.performed check_82a418a2be96_5.office check_82a418a2be96_5.matter = .no :=
  missing_iff _ _
example : tests check_82a418a2be96_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第六条（节选）　市、区（市）特种设备安全监督管理部门负责本行政区域内的电梯安全监督管理工作。
直接负责事项
-/
def check_89b9dfa76827_6 : Rule := ⟨.direct, "市、区（市）特种设备安全监督管理部门", "本行政区域内的电梯安全监督管理工作"⟩
theorem rule_89b9dfa76827_6 (x : Record) :
    assess check_89b9dfa76827_6 x = .missing ↔
      x.inScope check_89b9dfa76827_6.office check_89b9dfa76827_6.matter = .yes ∧
      allocation check_89b9dfa76827_6 x = .yes ∧ x.performed check_89b9dfa76827_6.office check_89b9dfa76827_6.matter = .no :=
  missing_iff _ _
example : tests check_89b9dfa76827_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五条（节选）　林业主管部门负责石榴种质资源保护、良种繁育以及盆景盆栽和苗木行业指导管理等工作。
直接负责事项
-/
def check_48e95e2d42da_5 : Rule := ⟨.direct, "林业主管部门", "石榴种质资源保护、良种繁育以及盆景盆栽和苗木行业指导管理等工作"⟩
theorem rule_48e95e2d42da_5 (x : Record) :
    assess check_48e95e2d42da_5 x = .missing ↔
      x.inScope check_48e95e2d42da_5.office check_48e95e2d42da_5.matter = .yes ∧
      allocation check_48e95e2d42da_5 x = .yes ∧ x.performed check_48e95e2d42da_5.office check_48e95e2d42da_5.matter = .no :=
  missing_iff _ _
example : tests check_48e95e2d42da_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第五条（节选）　公安、民政、人力资源和社会保障、司法行政、农业农村、卫生健康、应急管理、城市管理等部门按照各自职责做好网格化服务管理相关工作。
职责分工事项
-/
def check_6cfade724379_5 : Rule := ⟨.allocated, "公安、民政、人力资源和社会保障、司法行政、农业农村、卫生健康、应急管理、城市管理等部门", "做好网格化服务管理相关工作"⟩
theorem rule_6cfade724379_5 (x : Record) :
    assess check_6cfade724379_5 x = .missing ↔
      x.inScope check_6cfade724379_5.office check_6cfade724379_5.matter = .yes ∧
      allocation check_6cfade724379_5 x = .yes ∧ x.performed check_6cfade724379_5.office check_6cfade724379_5.matter = .no :=
  missing_iff _ _
example : tests check_6cfade724379_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
