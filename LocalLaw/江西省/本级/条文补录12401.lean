import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十九条（节选）　在省人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议提名，常务委员会会议通过。
明列经办方与办理记录
-/
def check_ee171fc82013_19 : Rule :=
  ⟨"在省人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，", "主任会议", .listed, "提名，常务委员会会议通过"⟩
theorem rule_ee171fc82013_19 (e : Evidence) :
    recorded check_ee171fc82013_19 e = true ↔ e.inScope check_ee171fc82013_19.context = true ∧
      e.sameMatter = true ∧ required check_ee171fc82013_19 e :=
  recorded_iff check_ee171fc82013_19 e
example : tests check_ee171fc82013_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十四条（节选）　省人民代表大会补选省人民代表大会常务委员会组成人员，省长、副省长，省高级人民法院院长，省人民检察院检察长和全国人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由省人民代表大会决定。
明列经办方与办理记录
-/
def check_c00bf9c04d49_44 : Rule :=
  ⟨"省人民代表大会补选省人民代表大会常务委员会组成人员，省长、副省长，省高级人民法院院长，省人民检察院检察长和全国人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法", "省人民代表大会", .listed, "决定"⟩
theorem rule_c00bf9c04d49_44 (e : Evidence) :
    recorded check_c00bf9c04d49_44 e = true ↔ e.inScope check_c00bf9c04d49_44.context = true ∧
      e.sameMatter = true ∧ required check_c00bf9c04d49_44 e :=
  recorded_iff check_c00bf9c04d49_44 e
example : tests check_c00bf9c04d49_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十一条（节选）　区域性、行业性工资集体协商的职工方代表由本区域、行业工会直接选派，并经公示后产生。
明列经办方与办理记录
-/
def check_835ef11d152a_31 : Rule :=
  ⟨"区域性、行业性工资集体协商的职工方代表", "本区域、行业工会", .listed, "直接选派，并经公示后产生"⟩
theorem rule_835ef11d152a_31 (e : Evidence) :
    recorded check_835ef11d152a_31 e = true ↔ e.inScope check_835ef11d152a_31.context = true ∧
      e.sameMatter = true ∧ required check_835ef11d152a_31 e :=
  recorded_iff check_835ef11d152a_31 e
example : tests check_835ef11d152a_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第三十一条（节选）　对该单位主要负责人和直接责任人员，由有关部门依法给予处分。
明列经办方与办理记录
-/
def check_e2edd1c806f3_31 : Rule :=
  ⟨"对该单位主要负责人和直接责任人员，", "有关部门", .listed, "依法给予处分"⟩
theorem rule_e2edd1c806f3_31 (e : Evidence) :
    recorded check_e2edd1c806f3_31 e = true ↔ e.inScope check_e2edd1c806f3_31.context = true ∧
      e.sameMatter = true ∧ required check_e2edd1c806f3_31 e :=
  recorded_iff check_e2edd1c806f3_31 e
example : tests check_e2edd1c806f3_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十二条（节选）　定期抚恤金领取证件由发证机关予以注销，原享受的定期抚恤金自其死亡的次月起停发。
明列经办方与办理记录
-/
def check_4fc0fa2ae057_12 : Rule :=
  ⟨"定期抚恤金领取证件", "发证机关", .listed, "予以注销，原享受的定期抚恤金自其死亡的次月起停发"⟩
theorem rule_4fc0fa2ae057_12 (e : Evidence) :
    recorded check_4fc0fa2ae057_12 e = true ↔ e.inScope check_4fc0fa2ae057_12.context = true ∧
      e.sameMatter = true ∧ required check_4fc0fa2ae057_12 e :=
  recorded_iff check_4fc0fa2ae057_12 e
example : tests check_4fc0fa2ae057_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十九条（节选）　自本条例施行之日起一年内，市、县人民政府应当组织有关部门制定本城区的基准地价，并上报省人民政府，由省人民政府统一汇总公布。
明列经办方与办理记录
-/
def check_0a05f7f7fd9a_39 : Rule :=
  ⟨"自本条例施行之日起一年内，市、县人民政府应当组织有关部门制定本城区的基准地价，并上报省人民政府，", "省人民政府", .listed, "统一汇总公布"⟩
theorem rule_0a05f7f7fd9a_39 (e : Evidence) :
    recorded check_0a05f7f7fd9a_39 e = true ↔ e.inScope check_0a05f7f7fd9a_39.context = true ∧
      e.sameMatter = true ∧ required check_0a05f7f7fd9a_39 e :=
  recorded_iff check_0a05f7f7fd9a_39 e
example : tests check_0a05f7f7fd9a_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第四十五条（节选）　缴款人违反本条例规定，未按照规定的期限、金额缴纳政府非税收入的，由县级以上人民政府有关部门和执收单位按照职责分工责令其补缴应当缴交的款项，并按照法律、法规的规定加收滞纳金。
明列经办方与办理记录
-/
def check_1034aad14dff_45 : Rule :=
  ⟨"缴款人违反本条例规定，未按照规定的期限、金额缴纳政府非税收入的，", "县级以上人民政府有关部门和执收单位", .listed, "按照职责分工责令其补缴应当缴交的款项，并按照法律、法规的规定加收滞纳金"⟩
theorem rule_1034aad14dff_45 (e : Evidence) :
    recorded check_1034aad14dff_45 e = true ↔ e.inScope check_1034aad14dff_45.context = true ∧
      e.sameMatter = true ∧ required check_1034aad14dff_45 e :=
  recorded_iff check_1034aad14dff_45 e
example : tests check_1034aad14dff_45 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十条（节选）　股份合作企业的合并或者分立，由职工(股东)大会作出决议。
明列经办方与办理记录
-/
def check_05dc7d1961b0_40 : Rule :=
  ⟨"股份合作企业的合并或者分立，", "职工(股东)大会", .listed, "作出决议"⟩
theorem rule_05dc7d1961b0_40 (e : Evidence) :
    recorded check_05dc7d1961b0_40 e = true ↔ e.inScope check_05dc7d1961b0_40.context = true ∧
      e.sameMatter = true ∧ required check_05dc7d1961b0_40 e :=
  recorded_iff check_05dc7d1961b0_40 e
example : tests check_05dc7d1961b0_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
