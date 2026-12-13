import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十六条（节选）　工会工作人员违反本条例规定，妨碍职工行使民主管理权利，使职工合法权益遭受损害的，由同级工会或者上级工会责令改正，或者予以处分。
备选经办方的同案记录
-/
def check_441b8cf717e2_66 : Rule :=
  ⟨"工会工作人员违反本条例规定，妨碍职工行使民主管理权利，使职工合法权益遭受损害的，", "同级工会", .either "上级工会", "责令改正，或者予以处分"⟩
theorem rule_441b8cf717e2_66 (e : Evidence) :
    recorded check_441b8cf717e2_66 e = true ↔ e.inScope check_441b8cf717e2_66.context = true ∧
      e.sameMatter = true ∧ required check_441b8cf717e2_66 e :=
  recorded_iff check_441b8cf717e2_66 e
example : tests check_441b8cf717e2_66 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十七条（节选）　一百周岁以上老年人，由市老龄委员会办公室发给每人每月不低于一百元的长寿补贴金。
明列经办方与办理记录
-/
def check_a7c6648bb08a_17 : Rule :=
  ⟨"一百周岁以上老年人，", "市老龄委员会办公室", .listed, "发给每人每月不低于一百元的长寿补贴金"⟩
theorem rule_a7c6648bb08a_17 (e : Evidence) :
    recorded check_a7c6648bb08a_17 e = true ↔ e.inScope check_a7c6648bb08a_17.context = true ∧
      e.sameMatter = true ∧ required check_a7c6648bb08a_17 e :=
  recorded_iff check_a7c6648bb08a_17 e
example : tests check_a7c6648bb08a_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十八条（节选）　违反本办法第五条第二款、第六条第二款，擅自变更中小学校建设发展规划或者擅自改变中小学校规划预留用地使用性质的，由规划、国土资源管理部门依照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_321077a1d650_18 : Rule :=
  ⟨"违反本办法第五条第二款、第六条第二款，擅自变更中小学校建设发展规划或者擅自改变中小学校规划预留用地使用性质的，", "规划、国土资源管理部门", .listed, "依照有关法律、法规的规定处理"⟩
theorem rule_321077a1d650_18 (e : Evidence) :
    recorded check_321077a1d650_18 e = true ↔ e.inScope check_321077a1d650_18.context = true ∧
      e.sameMatter = true ∧ required check_321077a1d650_18 e :=
  recorded_iff check_321077a1d650_18 e
example : tests check_321077a1d650_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十四条（节选）　违反本条例规定，占用城市公共交通设施用地或者改变其用途的，由国土资源、城管执法等部门依法处理。
明列经办方与办理记录
-/
def check_480ef3e46de0_44 : Rule :=
  ⟨"违反本条例规定，占用城市公共交通设施用地或者改变其用途的，", "国土资源、城管执法等部门", .listed, "依法处理"⟩
theorem rule_480ef3e46de0_44 (e : Evidence) :
    recorded check_480ef3e46de0_44 e = true ↔ e.inScope check_480ef3e46de0_44.context = true ∧
      e.sameMatter = true ∧ required check_480ef3e46de0_44 e :=
  recorded_iff check_480ef3e46de0_44 e
example : tests check_480ef3e46de0_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第三十一条（节选）　违反本办法规定侵占、破坏山体的，由国土资源、林业和城乡绿化、城乡水务、环境保护、城管执法等部门依照有关法律法规规定予以处理。
明列经办方与办理记录
-/
def check_f1add642c296_31 : Rule :=
  ⟨"违反本办法规定侵占、破坏山体的，", "国土资源、林业和城乡绿化、城乡水务、环境保护、城管执法等部门", .listed, "依照有关法律法规规定予以处理"⟩
theorem rule_f1add642c296_31 (e : Evidence) :
    recorded check_f1add642c296_31 e = true ↔ e.inScope check_f1add642c296_31.context = true ∧
      e.sameMatter = true ∧ required check_f1add642c296_31 e :=
  recorded_iff check_f1add642c296_31 e
example : tests check_f1add642c296_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十九条（节选）　违反本规定擅自增设电梯的，由有关执法机构按照有关法律、法规的规定进行处理。
明列经办方与办理记录
-/
def check_42993a6cb260_19 : Rule :=
  ⟨"违反本规定擅自增设电梯的，", "有关执法机构", .listed, "按照有关法律、法规的规定进行处理"⟩
theorem rule_42993a6cb260_19 (e : Evidence) :
    recorded check_42993a6cb260_19 e = true ↔ e.inScope check_42993a6cb260_19.context = true ∧
      e.sameMatter = true ∧ required check_42993a6cb260_19 e :=
  recorded_iff check_42993a6cb260_19 e
example : tests check_42993a6cb260_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十九条（节选）　未按照本条例第三十三条规定公布财务活动情况及有关账目的，由农业行政管理部门给予通报，责令限期改正。
明列经办方与办理记录
-/
def check_d3bbc6e4d1fc_39 : Rule :=
  ⟨"未按照本条例第三十三条规定公布财务活动情况及有关账目的，", "农业行政管理部门", .listed, "给予通报，责令限期改正"⟩
theorem rule_d3bbc6e4d1fc_39 (e : Evidence) :
    recorded check_d3bbc6e4d1fc_39 e = true ↔ e.inScope check_d3bbc6e4d1fc_39.context = true ∧
      e.sameMatter = true ∧ required check_d3bbc6e4d1fc_39 e :=
  recorded_iff check_d3bbc6e4d1fc_39 e
example : tests check_d3bbc6e4d1fc_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第十条（节选）　公民献血后，由采供血机构发给国务院卫生行政部门制作的《无偿献血证》，并负责建立献血档案。
明列经办方与办理记录
-/
def check_f680082836e5_10 : Rule :=
  ⟨"公民献血后，", "采供血机构", .listed, "发给国务院卫生行政部门制作的《无偿献血证》，并负责建立献血档案"⟩
theorem rule_f680082836e5_10 (e : Evidence) :
    recorded check_f680082836e5_10 e = true ↔ e.inScope check_f680082836e5_10.context = true ∧
      e.sameMatter = true ∧ required check_f680082836e5_10 e :=
  recorded_iff check_f680082836e5_10 e
example : tests check_f680082836e5_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
