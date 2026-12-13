import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十七条（节选）　市人大常委会举行会议时，市人大常务委员会组成人员或人大代表，可以就计划和预算以及计划和预算执行中的有关问题提出询问，受询问的市人民政府及有关部门必须在会议期间当面给予说明。
选项和义务分句分别核对
-/
def check_55f0e797b17b_37 : Rule :=
  ⟨⟨"市人大常委会举行会议时，市人大常务委员会组成人员或人大代表，", .option, "就计划和预算以及计划和预算执行中的有关问题提出询问"⟩, ⟨"受询问的市人民政府及有关部门", .duty, "在会议期间当面给予说明"⟩⟩
theorem rule_55f0e797b17b_37 (a b : Evidence) :
    verified check_55f0e797b17b_37.first a (review check_55f0e797b17b_37 a b).1 ∧
    verified check_55f0e797b17b_37.second b (review check_55f0e797b17b_37 a b).2 :=
  verified_pair check_55f0e797b17b_37 a b
example : tests check_55f0e797b17b_37 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十三条（节选）　行政管理部门进行行政检查不出示证件和不按本条例规定进行行政检查登记的，被检查企业有权拒绝检查，并可以向人民政府法制机构或监察部门举报。
权利和选项分句分别核对
-/
def check_55bb1cc815a9_33 : Rule :=
  ⟨⟨"行政管理部门进行行政检查不出示证件和不按本条例规定进行行政检查登记的，被检查企业", .right, "拒绝检查"⟩, ⟨"并", .option, "向人民政府法制机构或监察部门举报"⟩⟩
theorem rule_55bb1cc815a9_33 (a b : Evidence) :
    verified check_55bb1cc815a9_33.first a (review check_55bb1cc815a9_33 a b).1 ∧
    verified check_55bb1cc815a9_33.second b (review check_55bb1cc815a9_33 a b).2 :=
  verified_pair check_55bb1cc815a9_33 a b
example : tests check_55bb1cc815a9_33 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第十四条（节选）　决定第（五）、（六）项事项，应当经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意；决定其他事项，应当经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意。
义务和义务分句分别核对
-/
def check_5a700e25ed78_14 : Rule :=
  ⟨⟨"决定第（五）、（六）项事项，", .duty, "经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意"⟩, ⟨"决定其他事项，", .duty, "经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意"⟩⟩
theorem rule_5a700e25ed78_14 (a b : Evidence) :
    verified check_5a700e25ed78_14.first a (review check_5a700e25ed78_14 a b).1 ∧
    verified check_5a700e25ed78_14.second b (review check_5a700e25ed78_14 a b).2 :=
  verified_pair check_5a700e25ed78_14 a b
example : tests check_5a700e25ed78_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第四十条（节选）　市、区（县）人民政府应当确保居民生活必需品市场供应，公共服务运营单位应当保障居民用水、用电、用气、通讯、出行等基本公共服务需求。
义务和义务分句分别核对
-/
def check_69ddfbab9c65_40 : Rule :=
  ⟨⟨"市、区（县）人民政府", .duty, "确保居民生活必需品市场供应"⟩, ⟨"公共服务运营单位", .duty, "保障居民用水、用电、用气、通讯、出行等基本公共服务需求"⟩⟩
theorem rule_69ddfbab9c65_40 (a b : Evidence) :
    verified check_69ddfbab9c65_40.first a (review check_69ddfbab9c65_40 a b).1 ∧
    verified check_69ddfbab9c65_40.second b (review check_69ddfbab9c65_40 a b).2 :=
  verified_pair check_69ddfbab9c65_40 a b
example : tests check_69ddfbab9c65_40 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
