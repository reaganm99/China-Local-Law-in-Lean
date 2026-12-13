import Std

/- 《白城市城区养犬管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城区养犬管理条例»

/- 原文
第八条　任何单位和个人有权劝阻、监督、举报违反本条例的行为。
城市管理、公安、农业农村（畜牧）等养犬管理部门应当公布受理举报的电话、信箱、电子邮箱等，接到举报后应当登记并及时处理，在十个工作日内将处理情况告知举报人。
受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
-/

/- 养犬管理举报受理程序。接到举报后登记、及时处理，十个工作日内向举报人告知处理情况，受理部门对举报人信息保密。 -/
def DogReportProcedure (registered timelyHandled confidential : Prop) (replyWorkdays : Nat) : Prop :=
  registered ∧ timelyHandled ∧ confidential ∧ replyWorkdays ≤ 10
theorem reportReplyWithinTenDays (registered timelyHandled confidential : Prop) (replyWorkdays : Nat)
    (h : DogReportProcedure registered timelyHandled confidential replyWorkdays) :
    replyWorkdays ≤ 10 := h.2.2.2
example : DogReportProcedure True True True 10 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ DogReportProcedure True True True 11 := fun h => (by decide : ¬ 11 ≤ 10) h.2.2.2

/- 原文
第二十条　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：
（一）机关办公、医疗保健、教育培训、金融机构等场所；
（二）图书馆、博物馆、体育场馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院等场所；
（三）饭店、宾馆、超市、农贸市场等场所；
（四）除出租车以外的公共交通工具，候车（机）室；
（五）设有犬只禁入标识的城市公园、广场等场所。
盲人携带导盲犬和肢体重度残疾人携带辅助犬不受本条限制。
-/

/- 携犬进入列明场所的禁入及例外。列明场所原则上禁入，但专门服务区域及依法携带导盲犬、辅助犬的情形除外。 -/
def DogEntryProhibited (listedPlace serviceArea guideDogCase assistanceDogCase : Prop) : Prop :=
  listedPlace ∧ ¬ serviceArea ∧ ¬ guideDogCase ∧ ¬ assistanceDogCase
theorem dogServiceAreaExempt (listedPlace serviceArea guideDogCase assistanceDogCase : Prop)
    (service : serviceArea) : ¬ DogEntryProhibited listedPlace serviceArea guideDogCase assistanceDogCase :=
  fun restricted => restricted.2.1 service
example : DogEntryProhibited True False False False :=
  ⟨trivial, id, id, id⟩
example : ¬ DogEntryProhibited True True False False :=
  dogServiceAreaExempt True True False False trivial
example : ¬ DogEntryProhibited True False True False := fun h => h.2.2.1 trivial

end LocalLaw.«吉林省».«白城市».«白城市城区养犬管理条例»


/- 《白城市城区养犬管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城区养犬管理条例».Extra31

/- 原文
第三十一条　违反本条例第十四条第二款规定，伪造、变造或者使用伪造、变造的犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌的，由公安机关依法查处。
-/

/- 全条。伪造、变造或使用伪造、变造的三类指定凭证，由公安机关依法查处 -/
inductive DogDocument where
  | rabiesCertificate | registration | smartTag | other

inductive DocumentConduct where
  | forge | alter | useForged | useAltered | other

def policeHandlesDogDocument (document : DogDocument) (conduct : DocumentConduct) : Bool :=
  match document, conduct with
  | .other, _ | _, .other => false
  | _, _ => true

theorem alteredDogTagUseTriggersPoliceHandling :
    policeHandlesDogDocument .smartTag .useAltered = true := by decide

example : policeHandlesDogDocument .registration .forge = true := by decide
example : policeHandlesDogDocument .rabiesCertificate .other = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市城区养犬管理条例».Extra31
