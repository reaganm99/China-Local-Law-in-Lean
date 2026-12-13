import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十一条（节选）　远离城镇污水处理设施、人口密集的村庄，应当建设农村生活污水处理设施。
正向行为及其限定核对
-/
def check_b3804afb5945_21 : Rule :=
  ⟨"远离城镇污水处理设施、人口密集的村庄，", .duty, none, "建设", "农村生活污水处理设施"⟩
theorem rule_b3804afb5945_21 (e : Evidence) :
    review check_b3804afb5945_21 e = .fulfilled ∨ review check_b3804afb5945_21 e = .exercised ∨
      review check_b3804afb5945_21 e = .prohibited ↔ occurred check_b3804afb5945_21 e :=
  event_iff check_b3804afb5945_21 e
example : tests check_b3804afb5945_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十九条（节选）　畜禽养殖应当实行棚圈内饲养，
正向行为及其限定核对
-/
def check_b3804afb5945_29 : Rule :=
  ⟨"畜禽养殖", .duty, none, "实行", "棚圈内饲养"⟩
theorem rule_b3804afb5945_29 (e : Evidence) :
    review check_b3804afb5945_29 e = .fulfilled ∨ review check_b3804afb5945_29 e = .exercised ∨
      review check_b3804afb5945_29 e = .prohibited ↔ occurred check_b3804afb5945_29 e :=
  event_iff check_b3804afb5945_29 e
example : tests check_b3804afb5945_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十三条（节选）　建设单位对新建住宅的供热设施，应当承担两个供热期的保修责任。
正向行为及其限定核对
-/
def check_8899824e13c3_43 : Rule :=
  ⟨"建设单位对新建住宅的供热设施，", .duty, none, "承担", "两个供热期的保修责任"⟩
theorem rule_8899824e13c3_43 (e : Evidence) :
    review check_8899824e13c3_43 e = .fulfilled ∨ review check_8899824e13c3_43 e = .exercised ∨
      review check_8899824e13c3_43 e = .prohibited ↔ occurred check_8899824e13c3_43 e :=
  event_iff check_8899824e13c3_43 e
example : tests check_8899824e13c3_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十条（节选）　建筑外立面应当保持整洁、美观，
正向行为及其限定核对
-/
def check_6e7b49deac7d_10 : Rule :=
  ⟨"建筑外立面", .duty, none, "保持", "整洁、美观"⟩
theorem rule_6e7b49deac7d_10 (e : Evidence) :
    review check_6e7b49deac7d_10 e = .fulfilled ∨ review check_6e7b49deac7d_10 e = .exercised ∨
      review check_6e7b49deac7d_10 e = .prohibited ↔ occurred check_6e7b49deac7d_10 e :=
  event_iff check_6e7b49deac7d_10 e
example : tests check_6e7b49deac7d_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第三十二条（节选）　冬季清雪时，含有融雪剂等化学产品的积雪不得堆放在绿地和树池内，
禁止行为与对象同案核对
-/
def check_d5bbabc1c327_32 : Rule :=
  ⟨"冬季清雪时，含有融雪剂等化学产品的积雪", .ban, none, "堆放", "在绿地和树池内"⟩
theorem rule_d5bbabc1c327_32 (e : Evidence) :
    review check_d5bbabc1c327_32 e = .fulfilled ∨ review check_d5bbabc1c327_32 e = .exercised ∨
      review check_d5bbabc1c327_32 e = .prohibited ↔ occurred check_d5bbabc1c327_32 e :=
  event_iff check_d5bbabc1c327_32 e
example : tests check_d5bbabc1c327_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十条（节选）　市、县人民政府生态环境主管部门，应当加强对保护区、准保护区和杨木水库上游区域污染物排放情况的监督检查，
正向行为及其限定核对
-/
def check_84ac870ae1df_30 : Rule :=
  ⟨"市、县人民政府生态环境主管部门，", .duty, none, "加强", "对保护区、准保护区和杨木水库上游区域污染物排放情况的监督检查"⟩
theorem rule_84ac870ae1df_30 (e : Evidence) :
    review check_84ac870ae1df_30 e = .fulfilled ∨ review check_84ac870ae1df_30 e = .exercised ∨
      review check_84ac870ae1df_30 e = .prohibited ↔ occurred check_84ac870ae1df_30 e :=
  event_iff check_84ac870ae1df_30 e
example : tests check_84ac870ae1df_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第八条（节选）　柞蚕产业发展规划编制应当尊重自然规律和市场规律，
正向行为及其限定核对
-/
def check_70e8aa592c56_8 : Rule :=
  ⟨"柞蚕产业发展规划编制", .duty, none, "尊重", "自然规律和市场规律"⟩
theorem rule_70e8aa592c56_8 (e : Evidence) :
    review check_70e8aa592c56_8 e = .fulfilled ∨ review check_70e8aa592c56_8 e = .exercised ∨
      review check_70e8aa592c56_8 e = .prohibited ↔ occurred check_70e8aa592c56_8 e :=
  event_iff check_70e8aa592c56_8 e
example : tests check_70e8aa592c56_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十一条（节选）　柞蚕生产应当使用国家或者省农业主管部门确认推广并适宜放养区域生态的蚕种；
正向行为及其限定核对
-/
def check_70e8aa592c56_21 : Rule :=
  ⟨"柞蚕生产", .duty, none, "使用", "国家或者省农业主管部门确认推广并适宜放养区域生态的蚕种"⟩
theorem rule_70e8aa592c56_21 (e : Evidence) :
    review check_70e8aa592c56_21 e = .fulfilled ∨ review check_70e8aa592c56_21 e = .exercised ∨
      review check_70e8aa592c56_21 e = .prohibited ↔ occurred check_70e8aa592c56_21 e :=
  event_iff check_70e8aa592c56_21 e
example : tests check_70e8aa592c56_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当加强对河道管理相邻区的管理，
正向行为及其限定核对
-/
def check_5e7102f40bf4_19 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .duty, none, "加强", "对河道管理相邻区的管理"⟩
theorem rule_5e7102f40bf4_19 (e : Evidence) :
    review check_5e7102f40bf4_19 e = .fulfilled ∨ review check_5e7102f40bf4_19 e = .exercised ∨
      review check_5e7102f40bf4_19 e = .prohibited ↔ occurred check_5e7102f40bf4_19 e :=
  event_iff check_5e7102f40bf4_19 e
example : tests check_5e7102f40bf4_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十四条（节选）　利用煤矿文化遗产，开展本条例第三十三条第二项、第四项、第六项所列活动，举办者应当事先提出保护煤矿文化遗产安全的方案，
正向行为及其限定核对
-/
def check_734a06b70d45_34 : Rule :=
  ⟨"利用煤矿文化遗产，开展本条例第三十三条第二项、第四项、第六项所列活动，举办者", .duty, (some "事先"), "提出", "保护煤矿文化遗产安全的方案"⟩
theorem rule_734a06b70d45_34 (e : Evidence) :
    review check_734a06b70d45_34 e = .fulfilled ∨ review check_734a06b70d45_34 e = .exercised ∨
      review check_734a06b70d45_34 e = .prohibited ↔ occurred check_734a06b70d45_34 e :=
  event_iff check_734a06b70d45_34 e
example : tests check_734a06b70d45_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十五条（节选）　利用煤矿文化遗产，开展本条例第三十三条所列活动，市人民政府文化主管部门应当进行保护工作指导，
正向行为及其限定核对
-/
def check_734a06b70d45_35 : Rule :=
  ⟨"利用煤矿文化遗产，开展本条例第三十三条所列活动，市人民政府文化主管部门", .duty, none, "进行", "保护工作指导"⟩
theorem rule_734a06b70d45_35 (e : Evidence) :
    review check_734a06b70d45_35 e = .fulfilled ∨ review check_734a06b70d45_35 e = .exercised ∨
      review check_734a06b70d45_35 e = .prohibited ↔ occurred check_734a06b70d45_35 e :=
  event_iff check_734a06b70d45_35 e
example : tests check_734a06b70d45_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
