import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第四十三条（节选）　本条例所称传统建筑，是指列入传统建筑保护名录的民宅、礼堂、庙宇、牌坊、书院、名人故居等建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_21c924dc56f4_43 : Rule :=
  ⟨"传统建筑", "列入传统建筑保护名录的民宅、礼堂、庙宇、牌坊、书院、名人故居等建（构）筑物"⟩
theorem rule_21c924dc56f4_43 (e : Review) :
    assess check_21c924dc56f4_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_21c924dc56f4_43.term = .yes ∧
      ((e.description check_21c924dc56f4_43.meaning = .yes ∧ e.usage check_21c924dc56f4_43.term = .no) ∨
       (e.description check_21c924dc56f4_43.meaning = .no ∧ e.usage check_21c924dc56f4_43.term = .yes)) :=
  conflict_iff check_21c924dc56f4_43 e
example : tests check_21c924dc56f4_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第四十一条（节选）　本条例所称雁门关农牧交错带，是指本省北部、西北部半湿润半干旱气候交汇地区草地农业和耕地农业契合发展带。
本法规术语与完整定义的双向比对
-/
def check_a060a236c9e1_41 : Rule :=
  ⟨"雁门关农牧交错带", "本省北部、西北部半湿润半干旱气候交汇地区草地农业和耕地农业契合发展带"⟩
theorem rule_a060a236c9e1_41 (e : Review) :
    assess check_a060a236c9e1_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a060a236c9e1_41.term = .yes ∧
      ((e.description check_a060a236c9e1_41.meaning = .yes ∧ e.usage check_a060a236c9e1_41.term = .no) ∨
       (e.description check_a060a236c9e1_41.meaning = .no ∧ e.usage check_a060a236c9e1_41.term = .yes)) :=
  conflict_iff check_a060a236c9e1_41 e
example : tests check_a060a236c9e1_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二条（节选）　本条例所称城市供水是指城市公共供水、自建设施供水和二次供水。
本法规术语与完整定义的双向比对
-/
def check_30a492a1f802_2 : Rule :=
  ⟨"城市供水", "城市公共供水、自建设施供水和二次供水"⟩
theorem rule_30a492a1f802_2 (e : Review) :
    assess check_30a492a1f802_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_30a492a1f802_2.term = .yes ∧
      ((e.description check_30a492a1f802_2.meaning = .yes ∧ e.usage check_30a492a1f802_2.term = .no) ∨
       (e.description check_30a492a1f802_2.meaning = .no ∧ e.usage check_30a492a1f802_2.term = .yes)) :=
  conflict_iff check_30a492a1f802_2 e
example : tests check_30a492a1f802_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二条（节选）　本条例所称外商投资企业是指在本省行政区域内的中外合资经营企业、中外合作经营企业和外资企业。
本法规术语与完整定义的双向比对
-/
def check_0fb94d727ff2_2 : Rule :=
  ⟨"外商投资企业", "在本省行政区域内的中外合资经营企业、中外合作经营企业和外资企业"⟩
theorem rule_0fb94d727ff2_2 (e : Review) :
    assess check_0fb94d727ff2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0fb94d727ff2_2.term = .yes ∧
      ((e.description check_0fb94d727ff2_2.meaning = .yes ∧ e.usage check_0fb94d727ff2_2.term = .no) ∨
       (e.description check_0fb94d727ff2_2.meaning = .no ∧ e.usage check_0fb94d727ff2_2.term = .yes)) :=
  conflict_iff check_0fb94d727ff2_2 e
example : tests check_0fb94d727ff2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十六条（节选）　本办法所称木材是指原木、锯材、树根、竹材、木片、木炭、纤维板、胶合板、木制半成品。
本法规术语与完整定义的双向比对
-/
def check_06e6f8ea9e51_46 : Rule :=
  ⟨"木材", "原木、锯材、树根、竹材、木片、木炭、纤维板、胶合板、木制半成品"⟩
theorem rule_06e6f8ea9e51_46 (e : Review) :
    assess check_06e6f8ea9e51_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_06e6f8ea9e51_46.term = .yes ∧
      ((e.description check_06e6f8ea9e51_46.meaning = .yes ∧ e.usage check_06e6f8ea9e51_46.term = .no) ∨
       (e.description check_06e6f8ea9e51_46.meaning = .no ∧ e.usage check_06e6f8ea9e51_46.term = .yes)) :=
  conflict_iff check_06e6f8ea9e51_46 e
example : tests check_06e6f8ea9e51_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二条（节选）　本条例所称技术市场是指技术买卖和中介各方为促进技术商品流通所进行的技术开发、技术转让、技术咨询、技术服务和技术中介等技术贸易活动。
本法规术语与完整定义的双向比对
-/
def check_6dd7ebcc7278_2 : Rule :=
  ⟨"技术市场", "技术买卖和中介各方为促进技术商品流通所进行的技术开发、技术转让、技术咨询、技术服务和技术中介等技术贸易活动"⟩
theorem rule_6dd7ebcc7278_2 (e : Review) :
    assess check_6dd7ebcc7278_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6dd7ebcc7278_2.term = .yes ∧
      ((e.description check_6dd7ebcc7278_2.meaning = .yes ∧ e.usage check_6dd7ebcc7278_2.term = .no) ∨
       (e.description check_6dd7ebcc7278_2.meaning = .no ∧ e.usage check_6dd7ebcc7278_2.term = .yes)) :=
  conflict_iff check_6dd7ebcc7278_2 e
example : tests check_6dd7ebcc7278_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第十六条（节选）　本条例所称旅游资源，是指具有观赏和游览价值，可以开发、利用并能产生经济效益和社会效益的自然景观、人文景观和民俗风情等。
本法规术语与完整定义的双向比对
-/
def check_d1eefdaebe9d_16 : Rule :=
  ⟨"旅游资源", "具有观赏和游览价值，可以开发、利用并能产生经济效益和社会效益的自然景观、人文景观和民俗风情等"⟩
theorem rule_d1eefdaebe9d_16 (e : Review) :
    assess check_d1eefdaebe9d_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d1eefdaebe9d_16.term = .yes ∧
      ((e.description check_d1eefdaebe9d_16.meaning = .yes ∧ e.usage check_d1eefdaebe9d_16.term = .no) ∨
       (e.description check_d1eefdaebe9d_16.meaning = .no ∧ e.usage check_d1eefdaebe9d_16.term = .yes)) :=
  conflict_iff check_d1eefdaebe9d_16 e
example : tests check_d1eefdaebe9d_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第三条（节选）　本条例所称机关运行保障,是指对机关运行所需经费、资产、服务、能源、资源等进行统筹、配置、管理、监督等行政活动。
本法规术语与完整定义的双向比对
-/
def check_4f43aa8b1966_3 : Rule :=
  ⟨"机关运行保障", "对机关运行所需经费、资产、服务、能源、资源等进行统筹、配置、管理、监督等行政活动"⟩
theorem rule_4f43aa8b1966_3 (e : Review) :
    assess check_4f43aa8b1966_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4f43aa8b1966_3.term = .yes ∧
      ((e.description check_4f43aa8b1966_3.meaning = .yes ∧ e.usage check_4f43aa8b1966_3.term = .no) ∨
       (e.description check_4f43aa8b1966_3.meaning = .no ∧ e.usage check_4f43aa8b1966_3.term = .yes)) :=
  conflict_iff check_4f43aa8b1966_3 e
example : tests check_4f43aa8b1966_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第三十四条（节选）　本条例所称泉域水资源，是指岩溶泉水的补给、径流和排泄区范围内的地表水、地下水。
本法规术语与完整定义的双向比对
-/
def check_24e5e4512db4_34 : Rule :=
  ⟨"泉域水资源", "岩溶泉水的补给、径流和排泄区范围内的地表水、地下水"⟩
theorem rule_24e5e4512db4_34 (e : Review) :
    assess check_24e5e4512db4_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_24e5e4512db4_34.term = .yes ∧
      ((e.description check_24e5e4512db4_34.meaning = .yes ∧ e.usage check_24e5e4512db4_34.term = .no) ∨
       (e.description check_24e5e4512db4_34.meaning = .no ∧ e.usage check_24e5e4512db4_34.term = .yes)) :=
  conflict_iff check_24e5e4512db4_34 e
example : tests check_24e5e4512db4_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
