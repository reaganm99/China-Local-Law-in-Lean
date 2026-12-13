import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十九条（节选）　设区的市和定州市、辛集市、县（市、区）人民代表大会代表建议、批评和意见处理工作可参照本办法执行。
参照依据与可比性记录
-/
def check_4a7ff8c618e2_39 : Rule :=
  ⟨"设区的市和定州市、辛集市、县（市、区）人民代表大会代表建议、批评和意见处理工作可", "本办法", "执行", .reference⟩
theorem rule_4a7ff8c618e2_39 (e : Evidence) :
    documented check_4a7ff8c618e2_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a7ff8c618e2_39.matter = .yes ∧
      e.identified check_4a7ff8c618e2_39.basis = .yes ∧ e.fits check_4a7ff8c618e2_39.matter check_4a7ff8c618e2_39.basis = .yes ∧
      condition check_4a7ff8c618e2_39.mode e = true ∧ e.performed check_4a7ff8c618e2_39.basis check_4a7ff8c618e2_39.action = .yes :=
  documented_iff check_4a7ff8c618e2_39 e
example : tests check_4a7ff8c618e2_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十五条（节选）　常务委员会会议审议议案，依照相关法律、法规的规定程序进行。
转引依据与办理记录
-/
def check_f3694bfb8133_25 : Rule :=
  ⟨"常务委员会会议审议议案，", "相关法律、法规的规定程序", "进行", .direct⟩
theorem rule_f3694bfb8133_25 (e : Evidence) :
    documented check_f3694bfb8133_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3694bfb8133_25.matter = .yes ∧
      e.identified check_f3694bfb8133_25.basis = .yes ∧ e.fits check_f3694bfb8133_25.matter check_f3694bfb8133_25.basis = .yes ∧
      condition check_f3694bfb8133_25.mode e = true ∧ e.performed check_f3694bfb8133_25.basis check_f3694bfb8133_25.action = .yes :=
  documented_iff check_f3694bfb8133_25 e
example : tests check_f3694bfb8133_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_e331197abdc3_2 : Rule :=
  ⟨"省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_e331197abdc3_2 (e : Evidence) :
    documented check_e331197abdc3_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_e331197abdc3_2.matter = .yes ∧
      e.identified check_e331197abdc3_2.basis = .yes ∧ e.fits check_e331197abdc3_2.matter check_e331197abdc3_2.basis = .yes ∧
      condition check_e331197abdc3_2.mode e = true ∧ e.performed check_e331197abdc3_2.basis check_e331197abdc3_2.action = .yes :=
  documented_iff check_e331197abdc3_2 e
example : tests check_e331197abdc3_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第十四条（节选）　县级以上各级人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_947ea75fd192_14 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_947ea75fd192_14 (e : Evidence) :
    documented check_947ea75fd192_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_947ea75fd192_14.matter = .yes ∧
      e.identified check_947ea75fd192_14.basis = .yes ∧ e.fits check_947ea75fd192_14.matter check_947ea75fd192_14.basis = .yes ∧
      condition check_947ea75fd192_14.mode e = true ∧ e.performed check_947ea75fd192_14.basis check_947ea75fd192_14.action = .yes :=
  documented_iff check_947ea75fd192_14 e
example : tests check_947ea75fd192_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，依照宪法和法律，实行民主选举、民主决策、民主管理、民主监督。
转引依据与办理记录
-/
def check_63a381afcc3f_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，", "宪法和法律", "实行民主选举、民主决策、民主管理、民主监督", .direct⟩
theorem rule_63a381afcc3f_2 (e : Evidence) :
    documented check_63a381afcc3f_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_63a381afcc3f_2.matter = .yes ∧
      e.identified check_63a381afcc3f_2.basis = .yes ∧ e.fits check_63a381afcc3f_2.matter check_63a381afcc3f_2.basis = .yes ∧
      condition check_63a381afcc3f_2.mode e = true ∧ e.performed check_63a381afcc3f_2.basis check_63a381afcc3f_2.action = .yes :=
  documented_iff check_63a381afcc3f_2 e
example : tests check_63a381afcc3f_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第九条（节选）　村民委员会成员的选举，依照《河北省村民委员会选举办法》进行。
转引依据与办理记录
-/
def check_63a381afcc3f_9 : Rule :=
  ⟨"村民委员会成员的选举，", "《河北省村民委员会选举办法》", "进行", .direct⟩
theorem rule_63a381afcc3f_9 (e : Evidence) :
    documented check_63a381afcc3f_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_63a381afcc3f_9.matter = .yes ∧
      e.identified check_63a381afcc3f_9.basis = .yes ∧ e.fits check_63a381afcc3f_9.matter check_63a381afcc3f_9.basis = .yes ∧
      condition check_63a381afcc3f_9.mode e = true ∧ e.performed check_63a381afcc3f_9.basis check_63a381afcc3f_9.action = .yes :=
  documented_iff check_63a381afcc3f_9 e
example : tests check_63a381afcc3f_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十九条（节选）　未设行政建制的工矿区、国有农场、林场、牧场场部及其基层居民点的规划建设管理，由其主管部门参照本条例执行。
参照依据与可比性记录
-/
def check_b963c3a0416f_49 : Rule :=
  ⟨"未设行政建制的工矿区、国有农场、林场、牧场场部及其基层居民点的规划建设管理，由其主管部门", "本条例", "执行", .reference⟩
theorem rule_b963c3a0416f_49 (e : Evidence) :
    documented check_b963c3a0416f_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_b963c3a0416f_49.matter = .yes ∧
      e.identified check_b963c3a0416f_49.basis = .yes ∧ e.fits check_b963c3a0416f_49.matter check_b963c3a0416f_49.basis = .yes ∧
      condition check_b963c3a0416f_49.mode e = true ∧ e.performed check_b963c3a0416f_49.basis check_b963c3a0416f_49.action = .yes :=
  documented_iff check_b963c3a0416f_49 e
example : tests check_b963c3a0416f_49 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十一条（节选）　县级以上人民政府建设主管部门依据有关法律法规对能源消耗状况予以公示。
转引依据与办理记录
-/
def check_b8f215997880_41 : Rule :=
  ⟨"县级以上人民政府建设主管部门", "有关法律法规", "对能源消耗状况予以公示", .direct⟩
theorem rule_b8f215997880_41 (e : Evidence) :
    documented check_b8f215997880_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8f215997880_41.matter = .yes ∧
      e.identified check_b8f215997880_41.basis = .yes ∧ e.fits check_b8f215997880_41.matter check_b8f215997880_41.basis = .yes ∧
      condition check_b8f215997880_41.mode e = true ∧ e.performed check_b8f215997880_41.basis check_b8f215997880_41.action = .yes :=
  documented_iff check_b8f215997880_41 e
example : tests check_b8f215997880_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第四十九条（节选）　电动两轮摩托车、电动三轮车按照相关法律、法规管理。
转引依据与办理记录
-/
def check_5929cc01053f_49 : Rule :=
  ⟨"电动两轮摩托车、电动三轮车", "相关法律、法规", "管理", .direct⟩
theorem rule_5929cc01053f_49 (e : Evidence) :
    documented check_5929cc01053f_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_5929cc01053f_49.matter = .yes ∧
      e.identified check_5929cc01053f_49.basis = .yes ∧ e.fits check_5929cc01053f_49.matter check_5929cc01053f_49.basis = .yes ∧
      condition check_5929cc01053f_49.mode e = true ∧ e.performed check_5929cc01053f_49.basis check_5929cc01053f_49.action = .yes :=
  documented_iff check_5929cc01053f_49 e
example : tests check_5929cc01053f_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
