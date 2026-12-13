import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十七条（节选）　在文物保护单位的建设控制地带内进行建设工程，不得危及文物保护单位的安全，
禁止行为与对象同案核对
-/
def check_d45f46b5e009_17 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行建设工程，", .ban, none, "危及", "文物保护单位的安全"⟩
theorem rule_d45f46b5e009_17 (e : Evidence) :
    review check_d45f46b5e009_17 e = .fulfilled ∨ review check_d45f46b5e009_17 e = .exercised ∨
      review check_d45f46b5e009_17 e = .prohibited ↔ occurred check_d45f46b5e009_17 e :=
  event_iff check_d45f46b5e009_17 e
example : tests check_d45f46b5e009_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十六条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_9a8ce6c14dde_66 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_9a8ce6c14dde_66 (e : Evidence) :
    review check_9a8ce6c14dde_66 e = .fulfilled ∨ review check_9a8ce6c14dde_66 e = .exercised ∨
      review check_9a8ce6c14dde_66 e = .prohibited ↔ occurred check_9a8ce6c14dde_66 e :=
  event_iff check_9a8ce6c14dde_66 e
example : tests check_9a8ce6c14dde_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七十条（节选）　基层立法联系点应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_9a8ce6c14dde_70 : Rule :=
  ⟨"基层立法联系点", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_9a8ce6c14dde_70 (e : Evidence) :
    review check_9a8ce6c14dde_70 e = .fulfilled ∨ review check_9a8ce6c14dde_70 e = .exercised ∨
      review check_9a8ce6c14dde_70 e = .prohibited ↔ occurred check_9a8ce6c14dde_70 e :=
  event_iff check_9a8ce6c14dde_70 e
example : tests check_9a8ce6c14dde_70 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第九条（节选）　天然气开发单位应当保证污染防治设施的正常运行，
正向行为及其限定核对
-/
def check_f22cbfba19cb_9 : Rule :=
  ⟨"天然气开发单位", .duty, none, "保证", "污染防治设施的正常运行"⟩
theorem rule_f22cbfba19cb_9 (e : Evidence) :
    review check_f22cbfba19cb_9 e = .fulfilled ∨ review check_f22cbfba19cb_9 e = .exercised ∨
      review check_f22cbfba19cb_9 e = .prohibited ↔ occurred check_f22cbfba19cb_9 e :=
  event_iff check_f22cbfba19cb_9 e
example : tests check_f22cbfba19cb_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十五条（节选）　库布其沙漠毛乌素沙地治理区域内符合公益林有关标准的林地，可以纳入森林生态效益补偿范围，
可选行为及其限定核对
-/
def check_d1405020d9d6_35 : Rule :=
  ⟨"库布其沙漠毛乌素沙地治理区域内符合公益林有关标准的林地，", .option, none, "纳入", "森林生态效益补偿范围"⟩
theorem rule_d1405020d9d6_35 (e : Evidence) :
    review check_d1405020d9d6_35 e = .fulfilled ∨ review check_d1405020d9d6_35 e = .exercised ∨
      review check_d1405020d9d6_35 e = .prohibited ↔ occurred check_d1405020d9d6_35 e :=
  event_iff check_d1405020d9d6_35 e
example : tests check_d1405020d9d6_35 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第七条（节选）　政务服务部门不得违法设立行政许可，
禁止行为明示修饰语核对
-/
def check_6e673c210492_7 : Rule :=
  ⟨"政务服务部门", .ban, (some "违法"), "设立", "行政许可"⟩
theorem rule_6e673c210492_7 (e : Evidence) :
    review check_6e673c210492_7 e = .fulfilled ∨ review check_6e673c210492_7 e = .exercised ∨
      review check_6e673c210492_7 e = .prohibited ↔ occurred check_6e673c210492_7 e :=
  event_iff check_6e673c210492_7 e
example : tests check_6e673c210492_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十七条（节选）　政务服务部门在公布的工作时间内不得拒绝服务，
禁止行为与对象同案核对
-/
def check_6e673c210492_17 : Rule :=
  ⟨"政务服务部门在公布的工作时间内", .ban, none, "拒绝", "服务"⟩
theorem rule_6e673c210492_17 (e : Evidence) :
    review check_6e673c210492_17 e = .fulfilled ∨ review check_6e673c210492_17 e = .exercised ∨
      review check_6e673c210492_17 e = .prohibited ↔ occurred check_6e673c210492_17 e :=
  event_iff check_6e673c210492_17 e
example : tests check_6e673c210492_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十六条（节选）　不动产登记应当实行登记、交易和缴税一窗受理、并行办理。
正向行为及其限定核对
-/
def check_6e673c210492_36 : Rule :=
  ⟨"不动产登记", .duty, none, "实行", "登记、交易和缴税一窗受理、并行办理"⟩
theorem rule_6e673c210492_36 (e : Evidence) :
    review check_6e673c210492_36 e = .fulfilled ∨ review check_6e673c210492_36 e = .exercised ∨
      review check_6e673c210492_36 e = .prohibited ↔ occurred check_6e673c210492_36 e :=
  event_iff check_6e673c210492_36 e
example : tests check_6e673c210492_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十条（节选）　报刊、广播、电视、互联网等媒体应当宣传文明行为典型事例，
正向行为及其限定核对
-/
def check_23258f84f155_30 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", .duty, none, "宣传", "文明行为典型事例"⟩
theorem rule_23258f84f155_30 (e : Evidence) :
    review check_23258f84f155_30 e = .fulfilled ∨ review check_23258f84f155_30 e = .exercised ∨
      review check_23258f84f155_30 e = .prohibited ↔ occurred check_23258f84f155_30 e :=
  event_iff check_23258f84f155_30 e
example : tests check_23258f84f155_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第十六条（节选）　化工类矿山开采应当采用绿色选矿（或加工）工艺技术和节能省电设备。
正向行为及其限定核对
-/
def check_4a2dd4f781f3_16 : Rule :=
  ⟨"化工类矿山开采", .duty, none, "采用", "绿色选矿（或加工）工艺技术和节能省电设备"⟩
theorem rule_4a2dd4f781f3_16 (e : Evidence) :
    review check_4a2dd4f781f3_16 e = .fulfilled ∨ review check_4a2dd4f781f3_16 e = .exercised ∨
      review check_4a2dd4f781f3_16 e = .prohibited ↔ occurred check_4a2dd4f781f3_16 e :=
  event_iff check_4a2dd4f781f3_16 e
example : tests check_4a2dd4f781f3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十九条（节选）　矿区生态修复费用的提取、使用情况和矿区生态修复方案的执行情况，应当纳入矿业权人勘查开采信息公示系统。
正向行为及其限定核对
-/
def check_4a2dd4f781f3_39 : Rule :=
  ⟨"矿区生态修复费用的提取、使用情况和矿区生态修复方案的执行情况，", .duty, none, "纳入", "矿业权人勘查开采信息公示系统"⟩
theorem rule_4a2dd4f781f3_39 (e : Evidence) :
    review check_4a2dd4f781f3_39 e = .fulfilled ∨ review check_4a2dd4f781f3_39 e = .exercised ∨
      review check_4a2dd4f781f3_39 e = .prohibited ↔ occurred check_4a2dd4f781f3_39 e :=
  event_iff check_4a2dd4f781f3_39 e
example : tests check_4a2dd4f781f3_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十四条（节选）　阿尔巴斯绒山羊养殖场（户）、保种场应当保持合理的种群数量和规模，
正向行为及其限定核对
-/
def check_64b1d751ff19_14 : Rule :=
  ⟨"阿尔巴斯绒山羊养殖场（户）、保种场", .duty, none, "保持", "合理的种群数量和规模"⟩
theorem rule_64b1d751ff19_14 (e : Evidence) :
    review check_64b1d751ff19_14 e = .fulfilled ∨ review check_64b1d751ff19_14 e = .exercised ∨
      review check_64b1d751ff19_14 e = .prohibited ↔ occurred check_64b1d751ff19_14 e :=
  event_iff check_64b1d751ff19_14 e
example : tests check_64b1d751ff19_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
