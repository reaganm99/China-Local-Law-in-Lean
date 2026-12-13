import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二条（节选）　本条例所称供水，是指原水供水、公共供水和自建设施供水。
本法规术语与完整定义的双向比对
-/
def check_40a5d7374c2c_2 : Rule :=
  ⟨"供水", "原水供水、公共供水和自建设施供水"⟩
theorem rule_40a5d7374c2c_2 (e : Review) :
    assess check_40a5d7374c2c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_40a5d7374c2c_2.term = .yes ∧
      ((e.description check_40a5d7374c2c_2.meaning = .yes ∧ e.usage check_40a5d7374c2c_2.term = .no) ∨
       (e.description check_40a5d7374c2c_2.meaning = .no ∧ e.usage check_40a5d7374c2c_2.term = .yes)) :=
  conflict_iff check_40a5d7374c2c_2 e
example : tests check_40a5d7374c2c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十七条（节选）　本条例所称的养犬人，是指饲养犬只的个人或者单位。
本法规术语与完整定义的双向比对
-/
def check_bd4abe27c286_57 : Rule :=
  ⟨"养犬人", "饲养犬只的个人或者单位"⟩
theorem rule_bd4abe27c286_57 (e : Review) :
    assess check_bd4abe27c286_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bd4abe27c286_57.term = .yes ∧
      ((e.description check_bd4abe27c286_57.meaning = .yes ∧ e.usage check_bd4abe27c286_57.term = .no) ∨
       (e.description check_bd4abe27c286_57.meaning = .no ∧ e.usage check_bd4abe27c286_57.term = .yes)) :=
  conflict_iff check_bd4abe27c286_57 e
example : tests check_bd4abe27c286_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二条（节选）　本条例所称出版物，是指图书、报纸、期刊、音像制品、电子出版物等。
本法规术语与完整定义的双向比对
-/
def check_d51453dc2516_2 : Rule :=
  ⟨"出版物", "图书、报纸、期刊、音像制品、电子出版物等"⟩
theorem rule_d51453dc2516_2 (e : Review) :
    assess check_d51453dc2516_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d51453dc2516_2.term = .yes ∧
      ((e.description check_d51453dc2516_2.meaning = .yes ∧ e.usage check_d51453dc2516_2.term = .no) ∨
       (e.description check_d51453dc2516_2.meaning = .no ∧ e.usage check_d51453dc2516_2.term = .yes)) :=
  conflict_iff check_d51453dc2516_2 e
example : tests check_d51453dc2516_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二条（节选）　本条例所称发展规划，是指市、区国民经济和社会发展规划纲要。
本法规术语与完整定义的双向比对
-/
def check_0cdb7b1f3301_2 : Rule :=
  ⟨"发展规划", "市、区国民经济和社会发展规划纲要"⟩
theorem rule_0cdb7b1f3301_2 (e : Review) :
    assess check_0cdb7b1f3301_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0cdb7b1f3301_2.term = .yes ∧
      ((e.description check_0cdb7b1f3301_2.meaning = .yes ∧ e.usage check_0cdb7b1f3301_2.term = .no) ∨
       (e.description check_0cdb7b1f3301_2.meaning = .no ∧ e.usage check_0cdb7b1f3301_2.term = .yes)) :=
  conflict_iff check_0cdb7b1f3301_2 e
example : tests check_0cdb7b1f3301_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第三条（节选）　本条例所称地下空间是指本市行政区域内地表以下空间。
本法规术语与完整定义的双向比对
-/
def check_4e0a855a74b7_3 : Rule :=
  ⟨"地下空间", "本市行政区域内地表以下空间"⟩
theorem rule_4e0a855a74b7_3 (e : Review) :
    assess check_4e0a855a74b7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4e0a855a74b7_3.term = .yes ∧
      ((e.description check_4e0a855a74b7_3.meaning = .yes ∧ e.usage check_4e0a855a74b7_3.term = .no) ∨
       (e.description check_4e0a855a74b7_3.meaning = .no ∧ e.usage check_4e0a855a74b7_3.term = .yes)) :=
  conflict_iff check_4e0a855a74b7_3 e
example : tests check_4e0a855a74b7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十四条（节选）　本条例所称市民体育健身设施，是指公共体育设施以及其他向市民开放用于开展体育健身活动的建（构）筑物、场地和设备。
本法规术语与完整定义的双向比对
-/
def check_35b03af98b37_44 : Rule :=
  ⟨"市民体育健身设施", "公共体育设施以及其他向市民开放用于开展体育健身活动的建（构）筑物、场地和设备"⟩
theorem rule_35b03af98b37_44 (e : Review) :
    assess check_35b03af98b37_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_35b03af98b37_44.term = .yes ∧
      ((e.description check_35b03af98b37_44.meaning = .yes ∧ e.usage check_35b03af98b37_44.term = .no) ∨
       (e.description check_35b03af98b37_44.meaning = .no ∧ e.usage check_35b03af98b37_44.term = .yes)) :=
  conflict_iff check_35b03af98b37_44 e
example : tests check_35b03af98b37_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十二条（节选）　本条例所称测绘成果，是指通过测绘活动完成的地理坐标数据、地形地貌影像、各类地图等有关资料。
本法规术语与完整定义的双向比对
-/
def check_8babb139263a_22 : Rule :=
  ⟨"测绘成果", "通过测绘活动完成的地理坐标数据、地形地貌影像、各类地图等有关资料"⟩
theorem rule_8babb139263a_22 (e : Review) :
    assess check_8babb139263a_22 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8babb139263a_22.term = .yes ∧
      ((e.description check_8babb139263a_22.meaning = .yes ∧ e.usage check_8babb139263a_22.term = .no) ∨
       (e.description check_8babb139263a_22.meaning = .no ∧ e.usage check_8babb139263a_22.term = .yes)) :=
  conflict_iff check_8babb139263a_22 e
example : tests check_8babb139263a_22 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十一条（节选）　本条例所称测量标志，是指测绘单位为进行测量而埋设或者建造的金属觇标、木质觇标和标石等标志。
本法规术语与完整定义的双向比对
-/
def check_8babb139263a_31 : Rule :=
  ⟨"测量标志", "测绘单位为进行测量而埋设或者建造的金属觇标、木质觇标和标石等标志"⟩
theorem rule_8babb139263a_31 (e : Review) :
    assess check_8babb139263a_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8babb139263a_31.term = .yes ∧
      ((e.description check_8babb139263a_31.meaning = .yes ∧ e.usage check_8babb139263a_31.term = .no) ∨
       (e.description check_8babb139263a_31.meaning = .no ∧ e.usage check_8babb139263a_31.term = .yes)) :=
  conflict_iff check_8babb139263a_31 e
example : tests check_8babb139263a_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二条（节选）　本条例所称轨道交通，是指本市地铁、轻轨等城市轨道公共客运系统。
本法规术语与完整定义的双向比对
-/
def check_a0188ff8101d_2 : Rule :=
  ⟨"轨道交通", "本市地铁、轻轨等城市轨道公共客运系统"⟩
theorem rule_a0188ff8101d_2 (e : Review) :
    assess check_a0188ff8101d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a0188ff8101d_2.term = .yes ∧
      ((e.description check_a0188ff8101d_2.meaning = .yes ∧ e.usage check_a0188ff8101d_2.term = .no) ∨
       (e.description check_a0188ff8101d_2.meaning = .no ∧ e.usage check_a0188ff8101d_2.term = .yes)) :=
  conflict_iff check_a0188ff8101d_2 e
example : tests check_a0188ff8101d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
