import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第十四条（节选）　对法规起草过程中的重大分歧意见，提出地方性法规案的机关应当做好协调工作。
正向行为及其限定核对
-/
def check_a006f5967c82_14 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，提出地方性法规案的机关", .duty, none, "做好", "协调工作"⟩
theorem rule_a006f5967c82_14 (e : Evidence) :
    review check_a006f5967c82_14 e = .fulfilled ∨ review check_a006f5967c82_14 e = .exercised ∨
      review check_a006f5967c82_14 e = .prohibited ↔ occurred check_a006f5967c82_14 e :=
  event_iff check_a006f5967c82_14 e
example : tests check_a006f5967c82_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第五十六条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_a006f5967c82_56 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_a006f5967c82_56 (e : Evidence) :
    review check_a006f5967c82_56 e = .fulfilled ∨ review check_a006f5967c82_56 e = .exercised ∨
      review check_a006f5967c82_56 e = .prohibited ↔ occurred check_a006f5967c82_56 e :=
  event_iff check_a006f5967c82_56 e
example : tests check_a006f5967c82_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第十七条（节选）　旧城改造和新区建设不得影响历史城区，
禁止行为与对象同案核对
-/
def check_cb9e1d1b3a21_17 : Rule :=
  ⟨"旧城改造和新区建设", .ban, none, "影响", "历史城区"⟩
theorem rule_cb9e1d1b3a21_17 (e : Evidence) :
    review check_cb9e1d1b3a21_17 e = .fulfilled ∨ review check_cb9e1d1b3a21_17 e = .exercised ∨
      review check_cb9e1d1b3a21_17 e = .prohibited ↔ occurred check_cb9e1d1b3a21_17 e :=
  event_iff check_cb9e1d1b3a21_17 e
example : tests check_cb9e1d1b3a21_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第十六条（节选）　开发区应当建立档案馆或者档案中心，
正向行为及其限定核对
-/
def check_4b1b80d56c97_16 : Rule :=
  ⟨"开发区", .duty, none, "建立", "档案馆或者档案中心"⟩
theorem rule_4b1b80d56c97_16 (e : Evidence) :
    review check_4b1b80d56c97_16 e = .fulfilled ∨ review check_4b1b80d56c97_16 e = .exercised ∨
      review check_4b1b80d56c97_16 e = .prohibited ↔ occurred check_4b1b80d56c97_16 e :=
  event_iff check_4b1b80d56c97_16 e
example : tests check_4b1b80d56c97_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第二十六条（节选）　市文化和旅游、交通运输等主管部门应当优化长江沿线旅游资源配置，
正向行为及其限定核对
-/
def check_6e25e1714a0c_26 : Rule :=
  ⟨"市文化和旅游、交通运输等主管部门", .duty, none, "优化", "长江沿线旅游资源配置"⟩
theorem rule_6e25e1714a0c_26 (e : Evidence) :
    review check_6e25e1714a0c_26 e = .fulfilled ∨ review check_6e25e1714a0c_26 e = .exercised ∨
      review check_6e25e1714a0c_26 e = .prohibited ↔ occurred check_6e25e1714a0c_26 e :=
  event_iff check_6e25e1714a0c_26 e
example : tests check_6e25e1714a0c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第七条（节选）　从事镇江香醋生产，应当依法取得营业执照和载明镇江香醋类别的食品生产许可证，
正向行为及其限定核对
-/
def check_f257aa95d353_7 : Rule :=
  ⟨"从事镇江香醋生产，", .duty, (some "依法"), "取得", "营业执照和载明镇江香醋类别的食品生产许可证"⟩
theorem rule_f257aa95d353_7 (e : Evidence) :
    review check_f257aa95d353_7 e = .fulfilled ∨ review check_f257aa95d353_7 e = .exercised ∨
      review check_f257aa95d353_7 e = .prohibited ↔ occurred check_f257aa95d353_7 e :=
  event_iff check_f257aa95d353_7 e
example : tests check_f257aa95d353_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
